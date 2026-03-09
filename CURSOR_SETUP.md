# Cursor Setup for ilcande-react-agents

Use the React/Vite/TypeScript agent suite in **Cursor**. Agents appear as subagents; skills load as Agent Skills.

## Installation

From your **frontend project root** (Vite/React app):

```bash
mkdir -p .cursor
curl -fsSL https://raw.githubusercontent.com/ilcande/ilcande-react-agents/main/install.sh | bash -s -- --cursor
```

Result:

| Symlink | Role in Cursor |
|--------|-----------------|
| `.cursor/agents/` | **Subagents** (tdd_red_agent, component_agent, hook_agent, etc.) |
| `.cursor/skills/` | **Agent Skills** (react-patterns, typescript-patterns, vitest-patterns, etc.) |
| `.cursor/commands/` | VEP command docs (vep-init, vep-feature, vep-wave, vep-state) |
| `.cursor/planning/` | PROJECT, REQUIREMENTS, ROADMAP, STATE, PHASE_PLAN |
| `.cursor/features/` | Feature spec template |

## Using agents

Invoke by **name** with `@` or `/`:

- `@tdd_red_agent write failing tests for a Button component`
- `@component_agent implement the Button component to pass the tests`
- `@hook_agent implement useToggle hook`
- `@tailwind_agent style the Button with Tailwind`
- `@lint_agent fix ESLint in src/components/Button`
- `@review_agent review the Button implementation`
- `@a11y_agent check Button for accessibility`

Same workflows as in the main guide — TDD (RED → GREEN → REFACTOR), composition, TypeScript.

## Using skills

Skills in `.cursor/skills/` are discovered by Cursor. The agent applies them when relevant. You can also invoke via `/` in chat (e.g. `/react-patterns`).

## VEP workflow in Cursor

VEP commands are not built-in slash commands. Run the workflow by asking the agent to follow the command docs:

1. **Init:** "Initialize VEP planning using `.cursor/commands/vep-init.md`."
2. **Feature:** "Run the VEP feature workflow from `.cursor/commands/vep-feature.md` for [feature name]."
3. **Wave:** "Execute Wave N from `planning/PHASE_PLAN.md` using the agents and skills listed."
4. **State:** "Update `planning/STATE.md` using `.cursor/commands/vep-state.md` and record context for next session."

Keep `planning/` in version control so the workflow stays consistent.

## Project rules

To give Cursor the same conventions (TDD, TypeScript, React patterns):

- Copy or symlink this repo's **CLAUDE.md** into your project as **AGENTS.md**, or add a rule in `.cursor/rules/` that references it.
- Example rule: "Follow the ilcande-react-agents conventions in CLAUDE.md (or AGENTS.md)."

## Quick reference

| Goal | In Cursor |
|------|-----------|
| RED phase | `@tdd_red_agent` |
| Component | `@component_agent` |
| Hook | `@hook_agent` |
| State | `@state_agent` |
| Styling | `@tailwind_agent` |
| Types | `@typescript_agent` |
| Lint | `@lint_agent` |
| Review | `@review_agent` |
| A11y | `@a11y_agent` |
| VEP init | Ask agent to follow `.cursor/commands/vep-init.md` |
| VEP feature | Ask agent to follow `.cursor/commands/vep-feature.md` |
| VEP wave N | Ask agent to run Wave N from `planning/PHASE_PLAN.md` |
| VEP state | Ask agent to follow `.cursor/commands/vep-state.md` |

More: [README.md](README.md), [CLAUDE.md](CLAUDE.md), [INSTALLATION_GUIDE.md](INSTALLATION_GUIDE.md).
