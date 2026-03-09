# ilcande-react-agents — Installation Guide

Install the React/Vite/TypeScript agent suite into your frontend project for **Claude Code** or **Cursor**.

---

## Claude Code

From your **frontend project root** (Vite/React app):

```bash
mkdir -p .claude
curl -fsSL https://raw.githubusercontent.com/ilcande/ilcande-react-agents/main/install.sh | bash
```

This clones the repo to `~/.ilcande-react-agents/` and creates symlinks in your project's `.claude/` (agents, commands, skills, features, planning).

---

## Cursor

From your **frontend project root**:

```bash
mkdir -p .cursor
curl -fsSL https://raw.githubusercontent.com/ilcande/ilcande-react-agents/main/install.sh | bash -s -- --cursor
```

Symlinks are created in `.cursor/` instead. Agents appear as subagents; skills as Agent Skills.

---

## What gets linked

- **agents** — TDD, component, hook, state, tailwind, TypeScript, lint, review, a11y
- **commands** — vep-init, vep-feature, vep-wave, vep-state
- **skills** — react-patterns, typescript-patterns, vitest-patterns, vite-setup, state-management
- **features** — FEATURE_TEMPLATE and README
- **planning** — PROJECT, REQUIREMENTS, ROADMAP, STATE, PHASE_PLAN templates

Your project only gets symlinks; content lives in `~/.ilcande-react-agents/` (or `ILCANDE_REACT_DIR` if set).

---

## Uninstall

**Claude:**
```bash
curl -fsSL https://raw.githubusercontent.com/ilcande/ilcande-react-agents/main/install.sh | bash -s -- --uninstall
```

**Cursor:**
```bash
curl -fsSL https://raw.githubusercontent.com/ilcande/ilcande-react-agents/main/install.sh | bash -s -- --cursor --uninstall
```

This removes the symlinks from `.claude/` or `.cursor/` and deletes `~/.ilcande-react-agents/`.

---

## Troubleshooting

- **"No .claude/ directory"** — Run `mkdir -p .claude` (or `mkdir -p .cursor`) in your project root, then run the install again.
- **Agents not showing in Cursor** — Confirm `.cursor/agents` is a symlink to `~/.ilcande-react-agents/agents` and reload Cursor if needed.
- **Custom install path** — Set `ILCANDE_REACT_DIR` before running the script, e.g. `ILCANDE_REACT_DIR=~/my-agents bash install.sh`.
