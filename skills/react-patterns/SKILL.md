---
name: react-patterns
description: React 18+ patterns - composition, hooks, performance, and component design
---

# React Patterns

Use when implementing or reviewing React components and hooks.

## Principles

- **Functional components** only; hooks for state and effects
- **Composition** over inheritance (children, render props, or compound components when needed)
- **Single responsibility** per component; split when a component does too much
- **Controlled vs uncontrolled:** prefer controlled for forms when you need validation/sync; uncontrolled when simple

## Component structure

- One component per file (or one feature folder with subcomponents)
- Props interface first; then implementation
- Destructure props with defaults: `function Button({ variant = 'primary', ...rest }: ButtonProps)`

## Hooks

- Custom hooks: prefix `use`; return tuple or object; document when they cause re-renders or async updates
- useEffect: specify deps; cleanup (return function) for subscriptions and fetch abort
- useCallback/useMemo: when passing to memoized children or when identity matters for effects

## Performance

- Avoid state that can be derived; lift state only as needed
- React.memo for components that re-render often with same props
- Lazy load routes: `React.lazy` + `Suspense`
- Lists: virtualize long lists (e.g. react-window) when needed

## File layout

- Colocate: component + test + styles (or in same folder)
- Barrel exports: `index.ts` re-exporting public API
- Types: in same file or `types.ts` in folder
