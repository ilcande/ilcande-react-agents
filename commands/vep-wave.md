# /vep-wave N — Execute Wave N

You execute **Wave N** from `planning/PHASE_PLAN.md` for the React frontend.

## Steps

### 1. Read PHASE_PLAN
- Open `planning/PHASE_PLAN.md` and find `<wave number="N">`.
- List all tasks in that wave (id, agent, title, files, verification, commit).

### 2. Execute tasks in parallel (when parallel="true")
- For each task in the wave, invoke the specified **agent** with the task title and files.
- Pass the task's `skills` as context if available.
- Run all tasks in the same message (parallel) unless the plan says sequential.

### 3. Verify each task
- After implementation, run the task's **verification** command (e.g. `pnpm test src/… --run`, `pnpm lint`).
- If verification fails, fix or report and do not mark the task done.

### 4. Commit (if user wants atomic commits)
- One commit per task with the suggested commit message.

### 5. Update state
- Optionally update `planning/STATE.md`: last wave completed = N, next = N+1.

## Rules
- Wave 1 must be RED: tests must fail before implementation, then pass after.
- Use the exact agent names from PHASE_PLAN (e.g. `@tdd_red_agent`, `@component_agent`).
- If the project uses npm/yarn, use that instead of pnpm in verification commands.
