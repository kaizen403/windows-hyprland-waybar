#!/bin/bash

ROFI_CMD="rofi -dmenu -i -theme ~/.config/waybar/scripts/win11-start-simple.rasi -p '🔍' -mesg '<b>Start Menu</b>'"

MENU_ITEMS=$(cat << 'EOF'
🌐  Firefox
📁  Files
📝  Text Editor
🖼️  Image Viewer
🎵  Music
📊  Calculator
📅  Calendar
📧  Mail
🎬  Video
⚙️  Settings
🔍  Search Apps
EOF
)

SELECTED=$(echo "$MENU_ITEMS" | $ROFI_CMD)

case "$SELECTED" in
    "🌐  Firefox")
        firefox &
        ;;
    "📁  Files")
        nautilus &
        ;;
    "📝  Text Editor")
        gedit &
        ;;
    "🖼️  Image Viewer")
        eog &
        ;;
    "🎵  Music")
        rhythmbox &
        ;;
    "📊  Calculator")
        gnome-calculator &
        ;;
    "📅  Calendar")
        gnome-calendar &
        ;;
    "📧  Mail")
        thunderbird &
        ;;
    "🎬  Video")
        totem &
        ;;
    "⚙️  Settings")
        gnome-control-center &
        ;;
    "🔍  Search Apps")
        rofi -show drun -theme ~/.config/waybar/scripts/win11-start-simple.rasi &
        ;;
esac
