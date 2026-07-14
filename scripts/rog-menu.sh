#!/usr/bin/env bash

current=$(asusctl profile get 2>/dev/null | head -1 | sed 's/Active profile: //')

items="󰈐  Quiet\n󰓅  Balanced\n  Performance"

case "$current" in
    Quiet)       selected=0 ;;
    Balanced)    selected=1 ;;
    Performance) selected=2 ;;
    *)           selected=0 ;;
esac

chosen=$(echo -e "$items" | rofi -dmenu \
    -i \
    -p "" \
    -mesg "  Power Profile" \
    -selected-row "$selected" \
    -theme "$HOME/.config/waybar/scripts/rog-profile.rasi" \
    2>/dev/null)

[ -z "$chosen" ] && exit 0

case "$chosen" in
    *"Quiet"*)       profile="Quiet" ;;
    *"Balanced"*)    profile="Balanced" ;;
    *"Performance"*) profile="Performance" ;;
    *)               exit 0 ;;
esac

if [ "$profile" != "$current" ]; then
    asusctl profile set "$profile" 2>/dev/null
    pkill -SIGRTMIN+9 waybar 2>/dev/null
fi
