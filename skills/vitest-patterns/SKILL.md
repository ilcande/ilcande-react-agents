---
name: vitest-patterns
description: Vitest and React Testing Library - unit and component testing patterns
---

# Vitest and React Testing Library

Use when writing or updating tests for React components and hooks.

## Setup

- Vitest as test runner; React Testing Library for components
- Config: `vitest.config.ts` (or inside `vite.config.ts`); globals or import `describe/it/expect` from `vitest`
- Queries: prefer `getByRole`, `getByLabelText`, `getByText`; avoid `getByTestId` for behavior

## Component tests

- Render with `render(<Component {...props} />)`; use `screen` for queries
- User actions: `userEvent.click()`, `userEvent.type()` (async)
- Assert: `expect(...).toBeInTheDocument()`, `toHaveBeenCalledWith`, etc.
- Async: `waitFor`, `findBy*` for updates after render

## Hook tests

- `renderHook` from `@testing-library/react`; `result.current` for hook return value
- Wrap in provider if the hook uses context
- Act: `act(() => { result.current.doSomething() })` when state updates

## RED phase (TDD)

- Write test first; run and see it fail (missing component or behavior)
- Test behavior and UX, not implementation (no testing state variables or internal functions)
- One behavior per test or one logical group

## Commands

- `pnpm test` or `pnpm vitest` (watch)
- `pnpm test --run` (single run, CI)
- `pnpm test path/to/file.test.tsx --run`

## Cleanup

- No need to call `cleanup` when using `render` from RTL (auto cleanup); use `afterEach` for extra teardown if needed.
