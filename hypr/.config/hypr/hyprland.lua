-- Omarchy-style Hyprland config (Lua, Hyprland >= 0.55)
-- Reference: https://wiki.hypr.land/configuring/

-- Monitors: "" means every monitor. Set scale = 2 by hand on a HiDPI laptop if auto looks tiny.
hl.monitor({ output = "", mode = "preferred", position = "auto", scale = "auto" })

local terminal = "ghostty"
local browser  = "flatpak run app.zen_browser.zen"   -- or "~/.local/share/zen/zen" if you extracted the archive
local files    = "nautilus --new-window"
local menu     = "fuzzel"

hl.env("XCURSOR_SIZE", "24")
hl.env("HYPRCURSOR_SIZE", "24")
hl.env("ELECTRON_OZONE_PLATFORM_HINT", "wayland")

-- Every key binding goes through key() instead of hl.bind(), with a short
-- description. It also writes the list to ~/.cache/hypr-keys.txt, which the
-- Super + K search menu reads.
local keys_file = os.getenv("HOME") .. "/.cache/hypr-keys.txt"
io.open(keys_file, "w"):close()
local function key(keys, description, action, opts)
  hl.bind(keys, action, opts)
  local f = io.open(keys_file, "a")
  f:write(string.format("%-28s %s\n", keys, description))
  f:close()
end

key("SUPER + RETURN", "Terminal", hl.dsp.exec_cmd(terminal))
key("SUPER + W", "Close window", hl.dsp.window.close())
key("SUPER + SHIFT + Q", "Log out (emergency exit)", hl.dsp.exit())   -- emergency exit, remove once the power menu works

------------------------------------------------------------------------
-- Look
------------------------------------------------------------------------
hl.config({
  general = {
    gaps_in = 5,
    gaps_out = 10,
    border_size = 2,
    col = {
      active_border = "rgb(89b4fa)",        -- Catppuccin Mocha blue
      inactive_border = "rgba(595959aa)",
    },
    resize_on_border = false,
    allow_tearing = false,
    layout = "dwindle",
  },

  decoration = {
    rounding = 0,
    shadow = { enabled = true, range = 2, render_power = 3, color = 0xee1a1a1a },
    blur = { enabled = true, size = 2, passes = 2, special = true, brightness = 0.60, contrast = 0.75 },
  },

  animations = { enabled = true },

  dwindle = { preserve_split = true, force_split = 2 },   -- new windows always open to the right or below

  misc = {
    disable_hyprland_logo = true,
    disable_splash_rendering = true,
    focus_on_activate = true,
  },

  cursor = { hide_on_key_press = true },

  input = {
    kb_layout = "us",
    follow_mouse = 1,
    repeat_rate = 40,
    repeat_delay = 250,
    touchpad = { natural_scroll = false },
  },
})

hl.curve("easeOutQuint", { type = "bezier", points = { { 0.23, 1 }, { 0.32, 1 } } })
hl.curve("linear",       { type = "bezier", points = { { 0, 0 }, { 1, 1 } } })
hl.curve("almostLinear", { type = "bezier", points = { { 0.5, 0.5 }, { 0.75, 1 } } })
hl.curve("quick",        { type = "bezier", points = { { 0.15, 0 }, { 0.1, 1 } } })

hl.animation({ leaf = "global",        enabled = true, speed = 10,   bezier = "default" })
hl.animation({ leaf = "border",        enabled = true, speed = 5.39, bezier = "easeOutQuint" })
hl.animation({ leaf = "windows",       enabled = true, speed = 3.79, bezier = "easeOutQuint" })
hl.animation({ leaf = "windowsIn",     enabled = true, speed = 4.1,  bezier = "easeOutQuint", style = "popin 87%" })
hl.animation({ leaf = "windowsOut",    enabled = true, speed = 1.49, bezier = "linear",       style = "popin 87%" })
hl.animation({ leaf = "fadeIn",        enabled = true, speed = 1.73, bezier = "almostLinear" })
hl.animation({ leaf = "fadeOut",       enabled = true, speed = 1.46, bezier = "almostLinear" })
hl.animation({ leaf = "fade",          enabled = true, speed = 3.03, bezier = "quick" })
hl.animation({ leaf = "layers",        enabled = true, speed = 3.81, bezier = "easeOutQuint" })
hl.animation({ leaf = "layersIn",      enabled = true, speed = 4,    bezier = "easeOutQuint", style = "fade" })
hl.animation({ leaf = "layersOut",     enabled = true, speed = 1.5,  bezier = "linear",       style = "fade" })
hl.animation({ leaf = "fadeLayersIn",  enabled = true, speed = 1.79, bezier = "almostLinear" })
hl.animation({ leaf = "fadeLayersOut", enabled = true, speed = 1.39, bezier = "almostLinear" })
hl.animation({ leaf = "workspaces",    enabled = false })   -- Omarchy switches workspaces instantly

------------------------------------------------------------------------
-- Keybindings (Omarchy key map)
------------------------------------------------------------------------
-- Apps
key("SUPER + SPACE",          "App launcher", hl.dsp.exec_cmd(menu))
key("SUPER + SHIFT + B",      "Browser", hl.dsp.exec_cmd(browser))
key("SUPER + SHIFT + RETURN", "Browser", hl.dsp.exec_cmd(browser))
key("SUPER + SHIFT + F",      "File manager", hl.dsp.exec_cmd(files))
key("SUPER + SHIFT + N",      "Neovim", hl.dsp.exec_cmd(terminal .. " -e nvim"))
key("SUPER + CTRL + T",       "System monitor (btop)", hl.dsp.exec_cmd(terminal .. " -e btop"))
key("SUPER + ALT + RETURN",   "Terminal with tmux", hl.dsp.exec_cmd(terminal .. ' -e bash -c "tmux attach || tmux new -s Work"'))

-- Windows
key("SUPER + J",       "Toggle split direction", hl.dsp.layout("togglesplit"))
key("SUPER + P",       "Pseudo-tile window", hl.dsp.window.pseudo())
key("SUPER + T",       "Toggle floating", hl.dsp.window.float({ action = "toggle" }))
key("SUPER + F",       "Full screen", hl.dsp.window.fullscreen({ mode = "fullscreen" }))
key("SUPER + ALT + F", "Full width", hl.dsp.window.fullscreen({ mode = "maximized" }))
key("ALT + TAB",       "Next window", hl.dsp.window.cycle_next())

for k, dir in pairs({ LEFT = "l", RIGHT = "r", UP = "u", DOWN = "d" }) do
  local name = ({ l = "left", r = "right", u = "up", d = "down" })[dir]
  key("SUPER + " .. k,         "Focus window " .. name, hl.dsp.focus({ direction = dir }))
  key("SUPER + SHIFT + " .. k, "Swap window " .. name,  hl.dsp.window.swap({ direction = dir }))
end

-- Resize with Super + minus / equals (code:20 and code:21 are those two keys)
key("SUPER + code:20",         "Shrink window width (Super + minus)", hl.dsp.window.resize({ x = -100, y = 0, relative = true }))
key("SUPER + code:21",         "Grow window width (Super + equals)", hl.dsp.window.resize({ x = 100, y = 0, relative = true }))
key("SUPER + SHIFT + code:20", "Shrink window height", hl.dsp.window.resize({ x = 0, y = -100, relative = true }))
key("SUPER + SHIFT + code:21", "Grow window height", hl.dsp.window.resize({ x = 0, y = 100, relative = true }))

-- Move and resize with the mouse
key("SUPER + mouse:272", "Move window (left drag)", hl.dsp.window.drag(),   { mouse = true })
key("SUPER + mouse:273", "Resize window (right drag)", hl.dsp.window.resize(), { mouse = true })

-- Workspaces: Super + 1..0 to switch, add Shift to move the window there
for i = 1, 10 do
  local k = i % 10
  key("SUPER + " .. k,         "Go to workspace " .. i,          hl.dsp.focus({ workspace = i }))
  key("SUPER + SHIFT + " .. k, "Move window to workspace " .. i, hl.dsp.window.move({ workspace = i }))
end
key("SUPER + TAB",         "Next workspace", hl.dsp.focus({ workspace = "e+1" }))
key("SUPER + SHIFT + TAB", "Previous workspace", hl.dsp.focus({ workspace = "e-1" }))
key("SUPER + mouse_down",  "Next workspace (scroll)", hl.dsp.focus({ workspace = "e+1" }))
key("SUPER + mouse_up",    "Previous workspace (scroll)", hl.dsp.focus({ workspace = "e-1" }))

-- Scratchpad: a hidden workspace that drops over the current one
key("SUPER + S",       "Show or hide scratchpad", hl.dsp.workspace.toggle_special("scratchpad"))
key("SUPER + ALT + S", "Move window to scratchpad", hl.dsp.window.move({ workspace = "special:scratchpad", follow = false }))

-- Three-finger swipe between workspaces on a touchpad
hl.gesture({ fingers = 3, direction = "horizontal", action = "workspace" })

-- Utilities
key("SUPER + ESCAPE",        "Power menu", hl.dsp.exec_cmd("~/.config/hypr/power-menu.sh"))
key("SUPER + CTRL + L",      "Lock screen", hl.dsp.exec_cmd("pidof hyprlock || hyprlock"))
key("SUPER + SHIFT + SPACE", "Hide or show the bar", hl.dsp.exec_cmd("pkill -SIGUSR1 waybar"))
key("SUPER + COMMA",         "Dismiss notification", hl.dsp.exec_cmd("makoctl dismiss"))
key("SUPER + SHIFT + COMMA", "Dismiss all notifications", hl.dsp.exec_cmd("makoctl dismiss --all"))
key("PRINT",                 "Screenshot a region", hl.dsp.exec_cmd('mkdir -p ~/Pictures && grim -g "$(slurp)" - | tee ~/Pictures/screenshot-$(date +%F-%H%M%S).png | wl-copy'))
key("SUPER + PRINT",         "Colour picker", hl.dsp.exec_cmd("pkill hyprpicker || hyprpicker -a"))
key("SUPER + K",             "Search key bindings", hl.dsp.exec_cmd("~/.config/hypr/keybinds.sh"))

-- Media keys (locked = works on the lock screen, repeating = hold to repeat)
key("XF86AudioRaiseVolume",  "Volume up", hl.dsp.exec_cmd("wpctl set-volume -l 1 @DEFAULT_AUDIO_SINK@ 5%+"), { locked = true, repeating = true })
key("XF86AudioLowerVolume",  "Volume down", hl.dsp.exec_cmd("wpctl set-volume @DEFAULT_AUDIO_SINK@ 5%-"),      { locked = true, repeating = true })
key("XF86AudioMute",         "Mute", hl.dsp.exec_cmd("wpctl set-mute @DEFAULT_AUDIO_SINK@ toggle"),     { locked = true })
key("XF86AudioMicMute",      "Mute microphone", hl.dsp.exec_cmd("wpctl set-mute @DEFAULT_AUDIO_SOURCE@ toggle"),   { locked = true })
key("XF86MonBrightnessUp",   "Brightness up", hl.dsp.exec_cmd("brightnessctl set 5%+"),                          { locked = true, repeating = true })
key("XF86MonBrightnessDown", "Brightness down", hl.dsp.exec_cmd("brightnessctl set 5%-"),                          { locked = true, repeating = true })
key("XF86AudioNext",         "Next track", hl.dsp.exec_cmd("playerctl next"),                                 { locked = true })
key("XF86AudioPlay",         "Play or pause", hl.dsp.exec_cmd("playerctl play-pause"),                           { locked = true })
key("XF86AudioPrev",         "Previous track", hl.dsp.exec_cmd("playerctl previous"),                             { locked = true })

------------------------------------------------------------------------
-- Autostart
------------------------------------------------------------------------
hl.on("hyprland.start", function()
  hl.exec_cmd("swaybg -i ~/.config/hypr/wallpaper.jpg -m fill")
  hl.exec_cmd("systemctl --user start hyprpolkitagent")   -- password prompts for GUI apps
  hl.exec_cmd("waybar")
  hl.exec_cmd("mako")
  hl.exec_cmd("hypridle")
end)

-- Wallpaper zooms in when it appears
hl.layer_rule({
  name = "wallpaper-zoom",
  match = { namespace = "wallpaper" },   -- swaybg's layer name
  animation = "popin 80%",
})

------------------------------------------------------------------------
-- Window rules
------------------------------------------------------------------------
hl.window_rule({ name = "no-maximize", match = { class = ".*" }, suppress_event = "maximize" })

hl.window_rule({ name = "tag-all", match = { class = ".*" }, tag = "+default-opacity" })
hl.window_rule({
  name = "opaque-apps",
  match = { class = ".*([fF]irefox|[cC]hrom(e|ium)|[bB]rave|zen|mpv|vlc|imv|ghostty).*" },   -- ghostty does its own transparency
  tag = "-default-opacity",
})
hl.window_rule({ name = "default-opacity", match = { tag = "default-opacity" }, opacity = "0.97 0.9" })
