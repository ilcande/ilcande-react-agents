# Feature: [Name]

> Use `/vep-feature` to generate this from a short feature name. It will call the feature spec workflow and produce `planning/PHASE_PLAN.md`.

## Overview

- **Goal:** One sentence.
- **Users:** Who uses it (e.g. logged-in user, admin).
- **Out of scope:** What this feature does not do.

## User stories

- As a [role], I want [action] so that [outcome].
- …

## Acceptance criteria

- [ ] Criterion 1 (verifiable)
- [ ] Criterion 2
- [ ] Criterion 3

## Components / hooks affected

- New: e.g. `Button`, `useAuth`
- Modified: e.g. `Header`, `App`

## Data / API

- Endpoints or types used (if any)
- Local state vs server state (TanStack Query, etc.)

## Out of scope

- Not part of this feature
- Deferred to later phase

## PHASE_PLAN waves (summary)

- Wave 1: RED — failing tests for new components/hooks
- Wave 2–3: Implementation (components, hooks, types, state)
- Wave 4–5: Styling, lint, a11y, review

Details go in `planning/PHASE_PLAN.md` after `/vep-feature`.
