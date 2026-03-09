# ilcande-react-agents — Project Guide

> Conventions and guidelines for React / Vite / TypeScript frontend development with this agent suite.

---

## Overview

This is **ilcande-react-agents**: specialized AI agents and skills for frontend development, with wave-based execution (VEP). Use it with **Claude Code** or **Cursor**. Pair with **VEP Rails Agents** for backend.

**Stack:** React 18+, Vite 5+, TypeScript 5+, Vitest, Tailwind CSS (optional), React Router.

---

## Principles

- **TDD:** RED → GREEN → REFACTOR. Write failing tests first (Vitest).
- **Components:** Functional components, clear props interfaces, composition over inheritance.
- **State:** Prefer local state; use context or external store (Zustand/Redux) only when needed.
- **Types:** Strict TypeScript; no `any` in public APIs.
- **A11y:** Semantic HTML, ARIA when needed, keyboard and screen-reader friendly.
- **No side effects in render:** Data fetching in hooks or loaders; keep components pure.

---

## Where code lives

| Concern | Location |
|--------|----------|
| Components | `src/components/` (or `src/features/…/components/`) |
| Hooks | `src/hooks/` |
| State (store) | `src/store/` or `src/state/` |
| API client | `src/api/` or `src/services/` |
| Types | `src/types/` or colocated |
| Tests | `src/**/*.test.ts(x)` or `**/__tests__/` |
| Styles | Tailwind / CSS modules / `src/styles/` |

---

## Agents (summary)

- **@tdd_red_agent** — Failing tests first (RED).
- **@component_agent** — React components (props, composition).
- **@hook_agent** — Custom hooks (data, behavior).
- **@state_agent** — Client state (context, Zustand, etc.).
- **@tailwind_agent** — Tailwind styling.
- **@typescript_agent** — Types and TS patterns.
- **@lint_agent** — ESLint/Prettier.
- **@review_agent** — Code quality.
- **@a11y_agent** — Accessibility.

---

## VEP commands

- `/vep-init` — Create planning files.
- `/vep-feature` — Spec + review + PHASE_PLAN.
- `/vep-wave N` — Run wave N (parallel tasks).
- `/vep-state` — Save state and next context.

---

## Skills

Skills add context for agents (e.g. `react-patterns`, `typescript-patterns`, `vitest-patterns`, `vite-setup`, `state-management`). See `skills/` in this repo.
