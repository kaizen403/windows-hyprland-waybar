#!/bin/bash

ROFI_THEME="${HOME}/.config/waybar/scripts/win11-apps.rasi"

Pinned=(
    "firefox.desktop"
    "code.desktop"
    "antigravity.desktop"
    "chromium.desktop"
    "org.gnome.Nautilus.desktop"
    "org.gnome.Console.desktop"
    "org.gnome.Settings.desktop"
    "dev.zed.Zed.desktop"
)

menu_items=""
for app in "${Pinned[@]}"; do
    if [ -f "/usr/share/applications/$app" ] || [ -f "$HOME/.local/share/applications/$app" ]; then
        menu_items+="$app\n"
    fi
done

echo -e "$menu_items" | rofi -dmenu \
    -theme "$ROFI_THEME" \
    -p "🔍" \
    -show-icons \
    -drun-icon-theme "hicolor"
