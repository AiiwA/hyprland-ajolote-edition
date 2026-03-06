#!/bin/bash
# ── Power Menu via Wofi ──

entries="⏻  Shutdown\n  Reboot\n󰗼  Logout\n󰤄  Suspend\n  Lock"

selected=$(echo -e "$entries" | wofi --dmenu \
    --prompt "Power Menu" \
    --width 280 \
    --height 260 \
    --cache-file /dev/null \
    --hide-scroll \
    --location center \
    --columns 1)

case "$selected" in
    *"Shutdown"*)
        systemctl poweroff
        ;;
    *"Reboot"*)
        systemctl reboot
        ;;
    *"Logout"*)
        hyprctl dispatch exit
        ;;
    *"Suspend"*)
        systemctl suspend
        ;;
    *"Lock"*)
        hyprlock || swaylock -f -c 181825
        ;;
esac
