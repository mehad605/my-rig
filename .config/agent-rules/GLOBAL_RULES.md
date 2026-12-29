# Global Agent Context Hygiene
- Keep context lean: if the user introduces an unrelated new topic in a long thread (roughly >80k–100k tokens or after multiple completed tasks), append one short line suggesting a fresh thread or `/compact` (zero extra tool calls).
- Keep replies concise; do not re-verify or re-dump unchanged state.
