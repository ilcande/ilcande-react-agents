# ilcande-react-agents

**A specialized AI agent suite for React / Vite / TypeScript frontend development with wave-based parallel execution.**

Use with **Claude Code** or **Cursor**. Pair with [VEP Rails Agents](https://github.com/rivettidaniel/vep-rails-agents) for full-stack: Rails backend + React frontend.

[![License](https://img.shields.io/badge/license-MIT-green?style=for-the-badge)](LICENSE)
[![React](https://img.shields.io/badge/React-18+-61dafb?style=for-the-badge&logo=react)](https://react.dev)
[![Vite](https://img.shields.io/badge/Vite-5+-646cff?style=for-the-badge&logo=vite)](https://vitejs.dev)
[![TypeScript](https://img.shields.io/badge/TypeScript-5+-3178c6?style=for-the-badge&logo=typescript)](https://www.typescriptlang.org/)
[![Claude Code](https://img.shields.io/badge/Claude_Code-compatible-blueviolet?style=for-the-badge)](https://claude.ai/code)
[![Cursor](https://img.shields.io/badge/Cursor-compatible-00d4aa?style=for-the-badge&logo=cursor)](https://cursor.com)

---

## Install

**Claude Code:**
```bash
mkdir -p .claude
curl -fsSL https://raw.githubusercontent.com/ilcande/ilcande-react-agents/main/install.sh | bash
```

**Cursor:**
```bash
mkdir -p .cursor
curl -fsSL https://raw.githubusercontent.com/ilcande/ilcande-react-agents/main/install.sh | bash -s -- --cursor
```

> Run from your **frontend project root** (Vite/React app). Requires a `.claude/` or `.cursor/` directory — create it with `mkdir -p .claude` or `mkdir -p .cursor` if needed.

**Uninstall:**
```bash
# Claude
curl -fsSL https://raw.githubusercontent.com/ilcande/ilcande-react-agents/main/install.sh | bash -s -- --uninstall

# Cursor
curl -fsSL https://raw.githubusercontent.com/ilcande/ilcande-react-agents/main/install.sh | bash -s -- --cursor --uninstall
```

---

## How it works

- **Global install:** Content is cloned to `~/.ilcande-react-agents/` (or set `ILCANDE_REACT_DIR`).
- **Project symlinks:** Your app gets symlinks in `.claude/` or `.cursor/` to `agents`, `commands`, `skills`, `features`, `planning`.
- **Wave-based execution:** Same VEP flow — `/vep-init`, `/vep-feature`, `/vep-wave N`, `/vep-state`.

---

## Components

| Component | Purpose |
|-----------|---------|
| **Agents** | TDD (RED), components, hooks, state, styling, lint, review, a11y, TypeScript |
| **Commands** | vep-init, vep-feature, vep-wave, vep-state |
| **Skills** | React patterns, TypeScript, Vitest, Vite, state management, Tailwind |
| **Planning** | PROJECT, REQUIREMENTS, ROADMAP, STATE, PHASE_PLAN |
| **Features** | Feature spec template and workflow |

---

## Quick workflow

1. **Initialize:** `/vep-init` — create planning files.
2. **Spec feature:** `/vep-feature` — spec + review + PHASE_PLAN with waves.
3. **Waves:** `/vep-wave 1` (RED tests) → `/vep-wave 2` (components/hooks) → … → `/vep-wave N` (QA).
4. **State:** `/vep-state` — save session state and next context.

---

## Docs

- [CLAUDE.md](CLAUDE.md) — Project guide and conventions.
- [CURSOR_SETUP.md](CURSOR_SETUP.md) — Cursor-specific setup.
- [INSTALLATION_GUIDE.md](INSTALLATION_GUIDE.md) — Detailed install and troubleshooting.

---

## License

MIT.
