#!/usr/bin/env bash
# Safe, idempotent root installer for power-saving + Btrfs suspend-then-hibernate (30 min).
# Auto-sizes swapfile from RAM (8g..32g), skips gracefully on non-Btrfs / non-GRUB / desktop boxes.
# Usage: sudo bash ~/my-rig/system/apply-power-root.sh
# Creates backups of /etc/fstab and /etc/default/grub before modifying them.
# Never deletes any user data.
set -euo pipefail

if [ "${EUID:-$(id -u)}" -ne 0 ]; then
  echo "Please run as root: sudo bash $0" >&2
  exit 1
fi

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
ETC_SRC="$SCRIPT_DIR/etc"
TS="$(date +%Y%m%d-%H%M%S)"
SWAP_DIR="/swap"
SWAP_FILE="$SWAP_DIR/swapfile"

# Auto-size swapfile to match installed RAM (rounded up to GiB, clamped 8..32 GiB)
RAM_KB="$(awk '/^MemTotal:/ {print $2}' /proc/meminfo 2>/dev/null || echo 16777216)"
SWAP_GB=$(( (RAM_KB + 1048575) / 1048576 ))
[ "$SWAP_GB" -lt 8 ] && SWAP_GB=8
[ "$SWAP_GB" -gt 32 ] && SWAP_GB=32
SWAP_SIZE="${SWAP_GB}g"
NEED_FREE_GB=$(( SWAP_GB + 4 ))

echo "==> 1/5 Installing /etc/ power, sleep, audio, NVIDIA, tmpfiles & powertop configs"
install -Dm644 "$ETC_SRC/systemd/sleep.conf.d/hibernate.conf" /etc/systemd/sleep.conf.d/hibernate.conf
install -Dm644 "$ETC_SRC/systemd/logind.conf.d/lid-hibernate.conf" /etc/systemd/logind.conf.d/lid-hibernate.conf
install -Dm644 "$ETC_SRC/tmpfiles.d/intel-turbo.conf" /etc/tmpfiles.d/intel-turbo.conf
install -Dm644 "$ETC_SRC/modprobe.d/audio-powersave.conf" /etc/modprobe.d/audio-powersave.conf
if lspci 2>/dev/null | grep -qi nvidia; then
  install -Dm644 "$ETC_SRC/modprobe.d/nvidia.conf" /etc/modprobe.d/nvidia.conf
fi
install -Dm644 "$ETC_SRC/systemd/system/powertop.service" /etc/systemd/system/powertop.service
SLEEP_HOOK_SRC="$SCRIPT_DIR/usr/lib/systemd/system-sleep/dualboot-ntfs-hibernate"
if [ -f "$SLEEP_HOOK_SRC" ]; then
  install -Dm755 "$SLEEP_HOOK_SRC" /usr/lib/systemd/system-sleep/dualboot-ntfs-hibernate
fi
for u in fstrim paccache snapper-cleanup plocate-updatedb; do
  if [ -f "$ETC_SRC/systemd/system/${u}.service.d/ac-only.conf" ]; then
    install -Dm644 "$ETC_SRC/systemd/system/${u}.service.d/ac-only.conf" "/etc/systemd/system/${u}.service.d/ac-only.conf"
  fi
done
# Switch CUPS from always-on daemon to socket/path on-demand activation (zero loss of printing)
if systemctl list-unit-files 2>/dev/null | grep -q '^cups\.socket'; then
  systemctl disable --now cups.service 2>/dev/null || true
  systemctl enable --now cups.socket cups.path 2>/dev/null || true
fi

# Apply immediately where supported without reboot
systemd-tmpfiles --create /etc/tmpfiles.d/intel-turbo.conf 2>/dev/null || true
if [ -w /sys/module/snd_hda_intel/parameters/power_save ]; then
  echo 1 > /sys/module/snd_hda_intel/parameters/power_save || true
fi
if [ -w /sys/module/snd_hda_intel/parameters/power_save_controller ]; then
  echo Y > /sys/module/snd_hda_intel/parameters/power_save_controller || true
fi

systemctl daemon-reload
systemctl restart powertop.service 2>/dev/null || true
if lspci 2>/dev/null | grep -qi nvidia; then
  systemctl enable nvidia-suspend.service nvidia-resume.service nvidia-hibernate.service nvidia-suspend-then-hibernate.service 2>/dev/null || true
  # On hybrid Intel/AMD + NVIDIA laptops, keep NVIDIA out of initramfs so
  # systemd-hibernate-resume doesn't hit nv_pmops_freeze() error -5 on wake.
  if lspci 2>/dev/null | grep -iE 'vga.*(intel|amd|ati)' >/dev/null 2>&1 \
     && [ -d /etc/mkinitcpio.conf.d ] && command -v mkinitcpio >/dev/null 2>&1; then
    MK_SRC="$ETC_SRC/mkinitcpio.conf.d/99-hibernate-no-early-nvidia.conf"
    MK_DST="/etc/mkinitcpio.conf.d/99-hibernate-no-early-nvidia.conf"
    if [ -f "$MK_SRC" ] && { [ ! -f "$MK_DST" ] || ! cmp -s "$MK_SRC" "$MK_DST"; }; then
      install -Dm644 "$MK_SRC" "$MK_DST"
      echo "==> Rebuilding initramfs (removing early NVIDIA so hibernate resume works cleanly)"
      mkinitcpio -P
    fi
  fi
fi

# Only configure Btrfs swapfile + GRUB resume on laptops/systems with Btrfs + GRUB
echo "==> 2/5 Checking Btrfs hibernation swapfile ($SWAP_SIZE for ~${RAM_KB} KB RAM)"
ROOT_FSTYPE="$(findmnt -no FSTYPE / 2>/dev/null || echo unknown)"
if [ "$ROOT_FSTYPE" != "btrfs" ]; then
  echo "  [skip] Root filesystem is '$ROOT_FSTYPE' (not btrfs); skipping automatic swapfile setup."
  exit 0
fi

HAS_BAT=0
for ps in /sys/class/power_supply/BAT*; do
  [ -d "$ps" ] && HAS_BAT=1 && break
done
if [ "$HAS_BAT" -eq 0 ] && [ "${FORCE_HIBERNATE:-0}" != "1" ]; then
  echo "  [skip] No battery detected (desktop); skipping swapfile/hibernate setup (set FORCE_HIBERNATE=1 to override)."
  exit 0
fi

if ! command -v grub-mkconfig >/dev/null 2>&1 || [ ! -f /etc/default/grub ]; then
  echo "  [skip] GRUB (/etc/default/grub + grub-mkconfig) not found; skipping bootloader resume= edit."
  exit 0
fi

if [ ! -f "$SWAP_FILE" ]; then
  AVAIL_GB="$(df -BG --output=avail / | tail -n1 | tr -dc '0-9')"
  if [ "${AVAIL_GB:-0}" -lt "$NEED_FREE_GB" ]; then
    echo "  [skip] Only ${AVAIL_GB} GiB free on / (need >= ${NEED_FREE_GB} GiB for ${SWAP_SIZE} swapfile). Free space and re-run."
    exit 0
  fi
  if [ ! -d "$SWAP_DIR" ]; then
    btrfs subvolume create "$SWAP_DIR"
  fi
  btrfs filesystem mkswapfile --size "$SWAP_SIZE" --uuid clear "$SWAP_FILE"
else
  echo "  [ok] Swapfile already exists at $SWAP_FILE; keeping it."
fi

if ! swapon --show=NAME --noheadings | grep -qx "$SWAP_FILE"; then
  swapon -p 0 "$SWAP_FILE"
fi

echo "==> 3/5 Ensuring /etc/fstab entry (pri=0 so zram0 stays primary for runtime swap)"
if ! grep -qF "$SWAP_FILE" /etc/fstab; then
  cp -a /etc/fstab "/etc/fstab.bak-$TS"
  printf '\n# Btrfs hibernation swapfile (pri=0 so zram0 remains preferred at runtime)\n%s none swap defaults,pri=0 0 0\n' "$SWAP_FILE" >> /etc/fstab
  echo "  Updated /etc/fstab (backup: /etc/fstab.bak-$TS)"
else
  echo "  [ok] /etc/fstab already contains $SWAP_FILE."
fi

echo "==> 4/5 Checking GRUB resume= and resume_offset="
ROOT_UUID="$(findmnt -no UUID /)"
RESUME_OFFSET="$(btrfs inspect-internal map-swapfile -r "$SWAP_FILE")"
if [ -z "$ROOT_UUID" ] || [ -z "$RESUME_OFFSET" ]; then
  echo "  [warn] Failed to determine ROOT_UUID ($ROOT_UUID) or RESUME_OFFSET ($RESUME_OFFSET); skipping GRUB update." >&2
  exit 0
fi

EXPECTED_TOKENS="resume=UUID=$ROOT_UUID resume_offset=$RESUME_OFFSET"
if grep -qF "resume=UUID=$ROOT_UUID" /etc/default/grub && grep -qF "resume_offset=$RESUME_OFFSET" /etc/default/grub; then
  echo "  [ok] /etc/default/grub already configured ($EXPECTED_TOKENS)."
else
  cp -a /etc/default/grub "/etc/default/grub.bak-$TS"
  python3 - "$ROOT_UUID" "$RESUME_OFFSET" <<'PY'
import re, sys
from pathlib import Path

uuid, offset = sys.argv[1], sys.argv[2]
p = Path("/etc/default/grub")
text = p.read_text(encoding="utf-8")

def update_line(m):
    quote = m.group(1)
    val = m.group(2)
    val = re.sub(r"\s*\bresume=\S+", "", val)
    val = re.sub(r"\s*\bresume_offset=\S+", "", val)
    val = f"{val.strip()} resume=UUID={uuid} resume_offset={offset}".strip()
    return f"GRUB_CMDLINE_LINUX_DEFAULT={quote}{val}{quote}"

new_text, count = re.subn(
    r"^GRUB_CMDLINE_LINUX_DEFAULT=(['\"])(.*?)\1",
    update_line,
    text,
    flags=re.M,
)
if count == 0:
    raise SystemExit("Could not find GRUB_CMDLINE_LINUX_DEFAULT in /etc/default/grub")
p.write_text(new_text, encoding="utf-8")
PY

  grub-mkconfig -o /boot/grub/grub.cfg
  echo "  Updated /etc/default/grub (backup: /etc/default/grub.bak-$TS) and rebuilt GRUB config."
fi

echo "==> 5/5 Done! Summary:"
echo "    - Lid close on battery: suspend-then-hibernate (30 min S3 -> full power-off hibernate)"
echo "    - Lid close on AC: fast S3 suspend"
echo "    - Swapfile: $SWAP_FILE ($SWAP_SIZE, pri=0)"
echo "    - Audio codec power saving: 1s idle (snd_hda_intel)"
echo "    - tmpfiles wheel-writable: no_turbo, min_perf_pct, hwp_dynamic_boost, EPP, pcie_aspm/policy"
echo "    - powertop.service ExecStartPost: fixed"
echo "    Reboot once if GRUB cmdline or modprobe options changed."
