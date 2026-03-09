---
name: state-management
description: Client-side state - local state, Context, Zustand, Redux; when to use what
---

# State Management in React

Use when choosing or implementing state (local, context, or store).

## Hierarchy

1. **Local state (useState/useReducer)** — Component-only; prefer by default
2. **Lifting state** — Parent passes props/callbacks; keep as low as possible
3. **Context** — Theme, auth, locale; moderate update frequency
4. **Store (Zustand/Redux)** — Cross-tree state; many subscribers; complex updates
5. **Server state** — Use TanStack Query (or similar); do not duplicate in global client state

## Context

- Create: `createContext<T>(defaultValue)`; provide with `<Context.Provider value={...}>`
- Consume: `useContext` or custom `useXContext()` that throws if used outside provider
- Split by concern (theme, auth, etc.); avoid one giant context
- Performance: context value identity matters; memoize or use state to avoid unnecessary re-renders

## Zustand

- Create store: `create((set) => ({ count: 0, inc: () => set((s) => ({ count: s.count + 1 })) }))`
- Selectors: use shallow or select only what you need to limit re-renders
- Slices or multiple stores for larger apps
- No providers; components subscribe where needed

## Redux (if project uses it)

- Slices; `createSlice` with reducers and actions
- Selectors with `createSelector` for derived state
- RTK Query for server state when Redux is central
- Prefer Zustand or Context for new code unless the app is already Redux-heavy

## Rules

- Do not put server-fetched data only in global state when a data-fetching library is used
- Derive state when possible; avoid storing what can be computed
- Keep state minimal; normalize only when necessary
