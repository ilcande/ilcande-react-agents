---
name: vite-setup
description: Vite 5+ project setup - config, aliases, env, and build
---

# Vite Setup for React + TypeScript

Use when creating or modifying Vite config and project structure.

## Create project

- `pnpm create vite@latest my-app -- --template react-ts`
- Or: `npm create vite@latest my-app -- --template react-ts`

## Structure

- `src/main.tsx` — entry; mount root component
- `src/App.tsx` — root component
- `index.html` at project root; script type="module" to `src/main.tsx`
- `vite.config.ts` — aliases, env prefix, build options

## Config (vite.config.ts)

- Resolve alias: `resolve.alias: { '@': path.resolve(__dirname, 'src') }`
- Env: only vars with `VITE_` are exposed to client
- Build: `build.outDir`, `build.sourcemap`; lib mode for component libs

## Scripts

- `dev`: `vite`
- `build`: `vite build`
- `preview`: `vite preview` (production build locally)
- `test`: `vitest` (add to project if not present)

## TypeScript

- `tsconfig.json`: `"moduleResolution": "bundler"`, `"module": "ESNext"`, strict on
- `tsconfig.node.json` for Vite config if needed
- Paths: mirror `vite.config` aliases in `compilerOptions.paths`

## Testing

- Vitest: `vitest` package; `@testing-library/react`, `jsdom`; config in `vitest.config.ts` or `vite.config.ts` test block
- No Jest; use Vitest's `vi` for mocks and timers
