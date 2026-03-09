#!/usr/bin/env bash
set -e

# ============================================================
#  ilcande-react-agents — Install script
#  React / Vite / TypeScript frontend agent suite
# ============================================================

REPO_URL="${REPO_URL:-https://github.com/ilcande/ilcande-react-agents.git}"
INSTALL_DIR="${ILCANDE_REACT_DIR:-$HOME/.ilcande-react-agents}"
# Target IDE: .claude (Claude Code) or .cursor (Cursor)
TARGET_DIR=".claude"
for arg in "$@"; do
  if [ "$arg" = "--cursor" ]; then TARGET_DIR=".cursor"; break; fi
done
if [ "${VEP_IDE:-}" = "cursor" ]; then TARGET_DIR=".cursor"; fi

GREEN='\033[0;32m'
BRIGHT_GREEN='\033[1;32m'
DIM='\033[2m'
RESET='\033[0m'
BOLD='\033[1m'

banner() {
  echo ""
  echo -e "${BRIGHT_GREEN}"
  echo "  ilcande-react-agents — React / Vite / TypeScript"
  echo "  Frontend AI agent suite with wave-based execution"
  echo ""
  echo -e "${RESET}"
}

step() { echo -e "${GREEN}▸${RESET} ${BOLD}$1${RESET}"; }
ok() { echo -e "${GREEN}✓${RESET} $1"; }
fail() { echo -e "\033[0;31m✗${RESET} $1" >&2; exit 1; }

check_deps() {
  command -v git >/dev/null 2>&1 || fail "git is required."
}

install_repo() {
  step "Installing ilcande-react-agents to $INSTALL_DIR"

  if [ -d "$INSTALL_DIR/.git" ]; then
    echo -e "  ${DIM}Updating...${RESET}"
    git -C "$INSTALL_DIR" pull --quiet --ff-only
    ok "Updated to latest version"
  else
    git clone --depth=1 --quiet "$REPO_URL" "$INSTALL_DIR"
    ok "Cloned to $INSTALL_DIR"
  fi
}

link_project() {
  if [ ! -d "$TARGET_DIR" ]; then
    echo ""
    echo -e "  ${DIM}No $TARGET_DIR/ in current directory.${RESET}"
    echo -e "  ${DIM}Create it: ${BOLD}mkdir -p $TARGET_DIR${RESET}"
    echo ""
    return
  fi

  step "Linking into $(pwd)/$TARGET_DIR/"

  COMPONENTS=("agents" "commands" "skills" "features" "planning")
  for component in "${COMPONENTS[@]}"; do
    target="$TARGET_DIR/$component"
    source="$INSTALL_DIR/$component"
    if [ -L "$target" ]; then rm "$target"; fi
    if [ -d "$source" ]; then
      ln -s "$source" "$target"
      ok "Linked $component"
    fi
  done
}

uninstall_vep() {
  step "Removing symlinks from $(pwd)/$TARGET_DIR/"
  COMPONENTS=("agents" "commands" "skills" "features" "planning")
  for component in "${COMPONENTS[@]}"; do
    target="$TARGET_DIR/$component"
    if [ -L "$target" ]; then rm "$target"; ok "Removed $target"; fi
  done
  step "Removing $INSTALL_DIR"
  if [ -d "$INSTALL_DIR" ]; then
    rm -rf "$INSTALL_DIR"
    ok "Removed $INSTALL_DIR"
  fi
  echo ""
  echo -e "${BOLD}  ilcande-react-agents uninstalled.${RESET}"
  echo ""
}

next_steps() {
  echo ""
  echo -e "${BRIGHT_GREEN}━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━${RESET}"
  echo -e "${BOLD}  Installed. Next:${RESET}"
  echo ""
  echo -e "  ${GREEN}/vep-init${RESET}      initialize planning files"
  echo -e "  ${GREEN}/vep-feature${RESET}   spec feature + generate PHASE_PLAN"
  echo -e "  ${GREEN}/vep-wave 1${RESET}    run RED phase (failing tests)"
  echo -e "  ${GREEN}/vep-state${RESET}     save session state"
  echo ""
  echo -e "  ${DIM}Docs: https://github.com/ilcande/ilcande-react-agents${RESET}"
  if [ "$TARGET_DIR" = ".cursor" ]; then
    echo -e "  ${DIM}Cursor: see CURSOR_SETUP.md${RESET}"
  fi
  echo -e "${BRIGHT_GREEN}━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━${RESET}"
  echo ""
}

main() {
  if [ "${1:-}" = "--uninstall" ]; then
    banner
    uninstall_vep
  else
    banner
    check_deps
    install_repo
    link_project
    next_steps
  fi
}

main "$@"
