# dotfiles

Omarchy-style Hyprland desktop on Fedora, Catppuccin Mocha, square corners, JetBrainsMono Nerd Font.

| Package | What | Links to |
|---|---|---|
| `hypr` | Hyprland (Lua config), hyprlock, hypridle, power menu, key search | `~/.config/hypr/` |
| `waybar` | Top bar | `~/.config/waybar/` |
| `fuzzel` | Launcher | `~/.config/fuzzel/` |
| `mako` | Notifications | `~/.config/mako/` |
| `ghostty` | Terminal | `~/.config/ghostty/` |
| `tmux` | Multiplexer (prefix `Ctrl+Space`) | `~/.config/tmux/` |
| `nvim` | LazyVim + Catppuccin | `~/.config/nvim/` |
| `bash` | `EDITOR=nvim` | `~/.bashrc.d/` |

## Install on a new machine

```bash
git clone https://github.com/NirjharBhattacharjee/dotfiles ~/dotfiles
cd ~/dotfiles
./setup.sh     # packages, Nerd Font, wallpaper, dark mode (needs sudo)
./install.sh   # symlinks; existing files go to ~/.dotfiles-backup/
```

Log out, choose **Hyprland** from the gear icon on the login screen.

Requires Hyprland 0.55+ (Lua config). The layout is GNU Stow compatible too: `stow hypr waybar ...`.

## Keys

`Super+Return` terminal · `Super+Space` launcher · `Super+W` close · `Super+Escape` power menu ·
`Super+K` searchable list of every binding · `Super+Alt+Return` tmux · `Super+Ctrl+L` lock.

## Troubleshooting

- Red bar at the top: `hyprctl configerrors`
- Empty boxes in the bar: Nerd Font missing, check `fc-list | grep "JetBrainsMono Nerd"`
