---
name: council
description: >
  Runs a zero-cost multi-model council loop to plan, build, review, optimize
  performance, polish UI, or debug any task across free models. Trigger when the
  user says "council" or asks for a council review.
---

# Council (Zero-Cost Multi-Task Edition)

Before launching Round 1, fix obvious blockers, make sure the working tree is inspectable, and run quick relevant checks (tests/typecheck/lint) so the council reviews a clean state. Skip fixes to code the user plans to discard.

## Council Roster (Strictly Free-Tier / Included Antigravity Only)

Never invoke paid APIs, paid OpenCode credits, or non-free OpenCode model slugs. Check `opencode models` when resolving OpenCode seats.

1. **Seat 1 — Architecture & Cross-File Reviewer (Antigravity Gemini 4 Hydrogen, Low Thinking)**
   - Primary: **`agy`** CLI with **`gemini-4-hydrogen-low`** at **`--effort low`** and **`--mode plan`** (uses your Antigravity account—never OpenCode's paid `opencode/gemini-*` slugs).
   - Fallback (only if `agy` is unavailable): `opencode/nemotron-3.5-super-vl-free` or `opencode/iceman-free`.
2. **Seat 2 — Deep Implementation, Performance & Edge Cases**
   - `opencode/deepseek-v4.1-flash-free` (fallback: `opencode/mimo-v2.6-flash-free` or current top `opencode/*-free` coding model).
3. **Seat 3 — UI/UX, Simplicity & Sanity Check**
   - `opencode/hy4-flash-free` or `opencode/flint-v1.1-free` (fallback: another live `opencode/*-free` model from `opencode models`).
4. **Seat 4 — ChatGPT Free (Non-Blocking, Optional)**
   - Web-only with no free API. Never block a round on it. At the end of the final round, include a short copy-paste summary prompt if the user wants a manual web sanity check.

If any OpenCode model is rate-limited (429), retired, or unconfigured, substitute another `opencode/*-free` model from `opencode models` once and note the substitution in the scorecard.

## Task Modes

Match the delegate prompt to the user's request:

- **UI & Visual Polish:** Layout hierarchy, spacing, typography, responsiveness, keyboard/a11y, loading/empty/error states, visual consistency. Demand concrete component/CSS changes.
- **Performance Optimization:** Unnecessary re-renders, waterfalls, bundle bloat, N+1 queries, blocking work, memory leaks. Demand specific bottlenecks and measurable reasoning.
- **Feature Building & Refactoring:** Architecture, edge cases, types, error handling, simpler designs.
- **Code / PR Audit:** Bugs, security flaws, regressions, missed requirements.

## How to Launch Delegates

Launch all 3 automated seats **in parallel**:

```bash
# Seat 1 — Antigravity Gemini 4 Hydrogen (Low thinking, read-only plan mode)
agy --mode plan --model gemini-4-hydrogen-low --effort low --print-timeout 120s -p "<prompt>"

# Seats 2 & 3 — OpenCode free models (archived, read-only plan agent)
opencode run --archived --agent plan --model <free-slug> "<prompt>"
```

- **Read-only enforcement:** Always pass `--mode plan` to `agy` (do **not** pass `--disable-slash-commands`, which disables `--mode plan`) and `--agent plan` to `opencode run`, **and** instruct each delegate in the prompt: *"READ-ONLY REVIEW: Do not edit, write, or create any files and do not run mutating shell commands."* Attach targeted context (`git diff`, specific file paths/snippets) rather than dumping whole repos so context limits aren't exceeded.
- **Timeout & resilience:** Cap each delegate run at ~120s. If a seat times out or hits a rate limit after one fallback, proceed with the remaining seats and record `rate-limited` or `timeout` in the scorecard.

## Delegate Prompt Contract

Give every delegate:
1. The user's exact goal and task mode.
2. The focused diff, file paths, or reproduction steps.
3. This scoring rubric and output format:
   - Return prioritized, concrete findings with exact `file:line` references (separate **Must-fix** from **Minor/Nit**).
   - End with `Score: X/10` using this rubric:
     - `9-10`: Shippable; no blocking bugs, security, perf, or UX issues.
     - `7-8`: Real issues worth fixing before shipping.
     - `<=6`: Major design, correctness, or regression flaws.

## Execution Loop

1. Launch all 3 automated delegates in parallel.
2. As each returns, validate findings against the actual codebase—**do not edit any files until all active delegates in the current round finish reading**.
3. Apply valid Must-fix improvements, verify with tests/typechecks/builds, and reject scope creep or churn.
4. Repeat up to **3 rounds max**. Stop early if:
   - All active automated delegates score **9/10 or higher**, OR
   - Only minor/style nits remain after Must-fix items are resolved.

## Output & PR Scorecard

Include this scorecard at the end of your final response (and if an open PR exists for the current branch and `gh` is authenticated, update the existing `## Council review` block in the PR description in place—never as a PR comment, and before any harness footer):

```markdown
## Council review
Rounds: <N>

| Delegate | Model | Round 1 | Round 2 |
| --- | --- | --- | --- |
| Seat 1 (Arch) | <slug> | X/10 | Y/10 |
| Seat 2 (Impl/Perf) | <slug> | X/10 | Y/10 |
| Seat 3 (UX/Simplicity) | <slug> | X/10 | Y/10 |
| ChatGPT Free | web | non-blocking | non-blocking |
```

- Record `no score`, `rate-limited`, or `timeout` if a delegate didn't return a numeric score.
- Follow the scorecard with a brief copy-paste prompt block for ChatGPT Free when helpful.
