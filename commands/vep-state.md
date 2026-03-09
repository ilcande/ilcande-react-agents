# /vep-state — Save Session State

You update **planning/STATE.md** with the current session outcome and context for the next session.

## Steps

### 1. Summarize current state
- Current phase and last wave completed.
- Any blockers or decisions made.
- ADRs to append (if any).

### 2. Update STATE.md
- **Current focus:** phase, wave, next action, blockers.
- **ADRs:** append new entries with date and title.
- **Context for next session:** a block the user can paste at the start of the next session (phase, wave, next step, blockers).
- **Session log:** append one line (e.g. "YYYY-MM-DD: Completed Wave 2; starting Wave 3").

### 3. Confirm
Tell the user STATE.md is updated and give them the "Context for next session" block to copy.

## Rules
- Keep "Context for next session" short and actionable.
- ADRs: short title, decision, rationale, status.
