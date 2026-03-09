---
name: typescript-patterns
description: TypeScript patterns for React - strict typing, generics, and inference
---

# TypeScript Patterns for React

Use when adding or refining types in a React/Vite app.

## Principles

- **Strict mode** on; avoid `any` in public APIs
- **Explicit at boundaries:** props, hook returns, API payloads
- **Infer inside:** let TypeScript infer inside functions when obvious
- **Generic when reusable:** e.g. `useState<T>`, custom hooks over heterogeneous data

## Props

- Always define an interface: `interface ButtonProps { variant?: 'primary' | 'secondary'; children: React.ReactNode }`
- Extend HTML attributes when wrapping native elements: `extends ButtonHTMLAttributes<HTMLButtonElement>`
- Use `React.ReactNode` for children unless you need only string or element

## Events

- Use React types: `ChangeEvent<HTMLInputElement>`, `MouseEvent<HTMLButtonElement>`, `FormEvent`
- Handler type: `(e: MouseEvent<HTMLButtonElement>) => void` or `React.MouseEventHandler<HTMLButtonElement>`

## Hooks

- Type state: `useState<User | null>(null)`
- Type ref: `useRef<HTMLInputElement>(null)`
- Custom hook return: explicit type for clarity and stability

## API / data

- Define request/response types or use `satisfies` for payloads
- Prefer interfaces for object shapes; type for unions/primitives
- Use `unknown` and narrow (type guards) when parsing external data

## Avoid

- `as` and `!` except when necessary (narrow after check)
- `any`; use `unknown` and narrow if needed
- Non-null assertion on refs before checking `.current`
