#!/bin/sh
case "$(printf 'Lock\nSuspend\nRestart\nShutdown\nLogout' | fuzzel --dmenu --lines 5 --width 20)" in
  Lock)     hyprlock ;;
  Suspend)  systemctl suspend ;;
  Restart)  systemctl reboot ;;
  Shutdown) systemctl poweroff ;;
  Logout)   hyprctl dispatch 'hl.dsp.exit()' ;;
esac
