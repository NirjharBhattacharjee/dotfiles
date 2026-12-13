#!/usr/bin/env bash
# One-time machine setup for Fedora: packages, font, wallpaper, dark mode.
# Then run ./install.sh to link the configs.
set -euo pipefail

sudo dnf copr enable -y nett00n/hyprland
sudo dnf copr enable -y scottames/ghostty
sudo dnf install -y --skip-unavailable \
  hyprland hyprlock hypridle hyprpicker hyprpolkitagent xdg-desktop-portal-hyprland \
  waybar mako swaybg fuzzel brightnessctl playerctl grim slurp wl-clipboard pavucontrol btop \
  ghostty tmux neovim git gcc make unzip ripgrep fd-find tree-sitter-cli

# JetBrainsMono Nerd Font
if ! fc-list | grep -q "JetBrainsMono Nerd Font"; then
  mkdir -p ~/.local/share/fonts/JetBrainsMonoNerd
  curl -fL https://github.com/ryanoasis/nerd-fonts/releases/latest/download/JetBrainsMono.tar.xz \
    | tar -xJ -C ~/.local/share/fonts/JetBrainsMonoNerd
  fc-cache -f
fi

# Wallpaper (not tracked in git)
mkdir -p ~/.config/hypr
[ -f ~/.config/hypr/wallpaper.jpg ] || curl -fL -o ~/.config/hypr/wallpaper.jpg \
  https://raw.githubusercontent.com/orangci/walls-catppuccin-mocha/master/vibrant-gate.png

gsettings set org.gnome.desktop.interface color-scheme prefer-dark
command -v nvim >/dev/null && xdg-mime default nvim.desktop text/plain

echo "Done. Now run ./install.sh, log out, and pick Hyprland from the gear icon."
