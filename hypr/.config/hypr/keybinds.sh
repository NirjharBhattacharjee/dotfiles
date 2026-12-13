#!/bin/sh
# Searchable list of every key binding: Hyprland (with descriptions), tmux, and Neovim pointers.
{
  cat ~/.cache/hypr-keys.txt
  grep -E '^bind' ~/.config/tmux/tmux.conf 2>/dev/null | sed -E \
    -e 's/^bind -n ([^ ]+) (.*)/tmux  \1  ->  \2/' \
    -e 's/^bind -T copy-mode-vi ([^ ]+) (.*)/tmux  copy mode \1  ->  \2/' \
    -e 's/^bind ([^ -][^ ]*) (.*)/tmux  prefix \1  ->  \2/'
  echo "Neovim  Space s k  ->  search all Neovim key bindings"
  echo "Neovim  Space      ->  menu of Neovim commands"
} | fuzzel --dmenu --width 90 --lines 20 --prompt "Search keys: " > /dev/null
