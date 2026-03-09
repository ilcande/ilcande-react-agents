# /vep-feature — Spec a Frontend Feature and Generate PHASE_PLAN

You orchestrate the **feature spec + review + PHASE_PLAN** workflow for a React/Vite/TS frontend.

## Steps

### 1. Get feature name
Ask: "What's the feature name?" (e.g. "auth login", "dashboard sidebar")

### 2. Write spec
- Create (or update) a feature spec under `planning/features/[name].md` or `features/[name].md`.
- Use the structure from `features/FEATURE_TEMPLATE.md`: overview, user stories, acceptance criteria, components/hooks affected, out of scope.

### 3. Review spec
- Review the spec for clarity and implementability (or call a reviewer agent if available).
- If score < 7 or critical gaps, revise and re-review.

### 4. Generate PHASE_PLAN
- Update `planning/PHASE_PLAN.md` with waves for this feature:
  - **Wave 1:** RED — failing tests (e.g. `@tdd_red_agent` for each component/hook).
  - **Wave 2–3:** Components, hooks, state (`@component_agent`, `@hook_agent`, `@state_agent`, `@typescript_agent`).
  - **Wave 4–5:** Styling, lint, a11y, review (`@tailwind_agent`, `@lint_agent`, `@a11y_agent`, `@review_agent`).
- Each task: id, agent, skills, depends_on, title, files, verification command, commit message.

### 5. Confirm
Tell the user the spec and PHASE_PLAN are ready; next step is `/vep-wave 1`.

## Rules
- Verification commands must be runnable (e.g. `pnpm test …`, `pnpm lint`).
- Max ~10 tasks per phase; split into multiple phases if needed.
