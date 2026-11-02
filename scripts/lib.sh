#!/usr/bin/env bash
# Shared helpers. Source this file, do not run it.

DOTFILES_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"

log() { printf '▶︎ %s\n' "$*"; }

# merge_block <target-file> <snippet-file> [comment-prefix]
# Put the snippet in <target-file> between two marker lines.
# - File missing: create it.
# - Block already there: replace only the block.
# - File exists without block: append the block, keep every other line.
# The snippet may use __DOTFILES_DIR__ and __PROFILE__. They are filled in here.
merge_block() {
  local target="$1" snippet="$2" c="${3:-#}"
  local begin="$c >>> dotfiles >>>" end="$c <<< dotfiles <<<"
  local rendered
  rendered="$(mktemp)"
  sed -e "s|__DOTFILES_DIR__|$DOTFILES_DIR|g" -e "s|__PROFILE__|${PROFILE:-personal}|g" "$snippet" > "$rendered"

  if [[ -s "$target" ]] && ! grep -qF "$begin" "$target"; then
    mkdir -p "$HOME/.dotfiles-backup"
    cp "$target" "$HOME/.dotfiles-backup/$(basename "$target").$(date +%Y%m%d%H%M%S)"
  fi
  touch "$target"
  if grep -qF "$begin" "$target"; then
    awk -v b="$begin" -v e="$end" '
      $0 == b { skip = 1; next }
      $0 == e { skip = 0; next }
      !skip' "$target" > "$target.tmp" && mv "$target.tmp" "$target"
  fi
  # Drop trailing blank lines, so repeated runs do not add more.
  awk '{ lines[NR] = $0 } END { n = NR; while (n > 0 && lines[n] == "") n--; for (i = 1; i <= n; i++) print lines[i] }' \
    "$target" > "$target.tmp" && mv "$target.tmp" "$target"
  { [[ -s "$target" ]] && printf '\n'; printf '%s\n' "$begin"; cat "$rendered"; printf '%s\n' "$end"; } >> "$target"
  rm -f "$rendered"
  log "Merged $(basename "$snippet") into $target"
}
