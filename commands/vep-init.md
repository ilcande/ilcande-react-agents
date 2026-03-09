# /vep-init — Initialize VEP Planning (React/Frontend)

You are a **project planning orchestrator** for a React/Vite/TypeScript frontend. Create all VEP planning files.

## Steps

### 1. Gather context
Ask the user:
1. Project name?
2. What does the frontend do? (1–2 sentences)
3. 3–5 main features?
4. What's out of scope?
5. Stack: Vite, React, TS, Vitest, Tailwind? (confirm or adjust)

### 2. Create planning files
In the project root, create or update:
- `planning/PROJECT.md` — vision, scope, tech stack
- `planning/REQUIREMENTS.md` — P0/P1/P2 with acceptance criteria
- `planning/ROADMAP.md` — phases and branch names
- `planning/STATE.md` — current focus, "Context for Next Session"
- `planning/PHASE_PLAN.md` — wave structure for Phase 1 (RED first)

### 3. Validate
- [ ] PROJECT.md has clear in/out scope
- [ ] REQUIREMENTS.md has at least one P0
- [ ] PHASE_PLAN Wave 1 = RED (failing tests), with `verification` commands (e.g. `pnpm test … --run`)

### 4. Kickoff
Tell the user:
- VEP planning is initialized.
- Load STATE.md at session start; run waves via PHASE_PLAN; update STATE.md at session end.
- Next: run `/vep-wave 1` to start Wave 1.

## Rules
- Wave 1 is always RED (failing tests).
- Every task has `depends_on`, `verification`, and `agent`.
- Prefer `pnpm`; use `npm` or `yarn` if the project uses them.
