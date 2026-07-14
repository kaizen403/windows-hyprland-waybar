#!/usr/bin/env bash
#
# Rofi-based power menu popup - Catppuccin Mocha + Neon Blue theme
#

options="󰌾  Lock\n󰐥  Shutdown\n󰜉  Reboot\n󰍃  Logout\n󰤄  Suspend"

selected=$(echo -e "$options" | rofi -dmenu -p "⏻ Power" -theme-str '
* {
    font: "JetBrains Mono 11";
    background-color: #11111b;
    text-color: #cdd6f4;
}

window {
    width: 180px;
    location: northeast;
    anchor: northeast;
    x-offset: -10px;
    y-offset: 40px;
    background-color: #11111b;
    border: 2px solid;
    border-color: #66ccff;
    border-radius: 12px;
}

mainbox {
    background-color: #11111b;
    children: [listview];
}

listview {
    lines: 5;
    background-color: #11111b;
    padding: 8px;
}

element {
    padding: 8px 12px;
    background-color: #11111b;
    text-color: #cdd6f4;
    border-radius: 8px;
}

element selected {
    background-color: #1e1e2e;
    text-color: #66ccff;
}

element-text {
    background-color: transparent;
    text-color: inherit;
}

inputbar {
    enabled: false;
}
')

case "$selected" in
    *"Lock"*) loginctl lock-session ;;
    *"Shutdown"*) systemctl poweroff ;;
    *"Reboot"*) systemctl reboot ;;
    *"Logout"*) loginctl terminate-session "$XDG_SESSION_ID" ;;
    *"Suspend"*) systemctl suspend ;;
esac
