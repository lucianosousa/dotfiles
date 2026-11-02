#!/usr/bin/env bash
# Usage: ./install.sh [--profile base|personal]
# Detects macOS or Linux, installs packages, then merges config into ~ .
set -euo pipefail
source "$(dirname "$0")/scripts/lib.sh"

PROFILE=""
while [[ $# -gt 0 ]]; do
  case "$1" in
    --profile) PROFILE="${2:-}"; shift 2 ;;
    *) echo "Unknown option: $1"; exit 1 ;;
  esac
done
if [[ -z "$PROFILE" ]]; then
  read -rp "Profile (base/personal): " PROFILE
fi
[[ "$PROFILE" == base || "$PROFILE" == personal ]] || { echo "Profile must be base or personal"; exit 1; }
export PROFILE

case "$(uname -s)" in
  Darwin) source "$DOTFILES_DIR/scripts/macos.sh" ;;
  Linux)  source "$DOTFILES_DIR/scripts/linux.sh" ;;
  *) echo "Unsupported OS"; exit 1 ;;
esac

# Config merge, same on both systems
merge_block ~/.gemrc            "$DOTFILES_DIR/files/gemrc"
merge_block ~/.gitignore_global "$DOTFILES_DIR/files/gitignore_global"
merge_block ~/.vimrc            "$DOTFILES_DIR/files/vimrc" '"'
merge_block ~/.bashrc           "$DOTFILES_DIR/files/bashrc"
merge_block ~/.bash_profile     "$DOTFILES_DIR/files/bash_profile"
merge_block ~/.profile          "$DOTFILES_DIR/files/profile"
merge_block ~/.zshrc            "$DOTFILES_DIR/files/zshrc"
merge_block ~/.gitconfig        "$DOTFILES_DIR/files/gitconfig"

log "Done. Open a new shell."
