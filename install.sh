#!/usr/bin/env bash
# Symlink every file in the package folders into $HOME.
# Existing files are moved to ~/.dotfiles-backup/<timestamp>/ first.
# Usage: ./install.sh            (all packages)
#        ./install.sh hypr tmux  (only these)
set -euo pipefail

DOTFILES="$(cd "$(dirname "$0")" && pwd)"
BACKUP="$HOME/.dotfiles-backup/$(date +%Y%m%d-%H%M%S)"
PACKAGES=("$@")
[ ${#PACKAGES[@]} -eq 0 ] && PACKAGES=(hypr waybar fuzzel mako ghostty tmux nvim bash)

for pkg in "${PACKAGES[@]}"; do
  [ -d "$DOTFILES/$pkg" ] || { echo "skip: no package '$pkg'"; continue; }
  while IFS= read -r -d '' src; do
    rel="${src#"$DOTFILES/$pkg/"}"
    dest="$HOME/$rel"
    if [ -L "$dest" ] && [ "$(readlink "$dest")" = "$src" ]; then
      continue
    fi
    if [ -e "$dest" ] || [ -L "$dest" ]; then
      mkdir -p "$BACKUP/$(dirname "$rel")"
      mv "$dest" "$BACKUP/$rel"
      echo "backed up ~/$rel"
    fi
    mkdir -p "$(dirname "$dest")"
    ln -s "$src" "$dest"
    echo "linked ~/$rel"
  done < <(find "$DOTFILES/$pkg" -type f -print0)
done
