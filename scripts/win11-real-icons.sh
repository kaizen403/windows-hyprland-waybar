#!/bin/bash

ROFI_THEME="${HOME}/.config/waybar/scripts/win11-grid.rasi"

get_app_name() {
    local desktop_file="$1"
    if [ -f "/usr/share/applications/${desktop_file}.desktop" ]; then
        grep "^Name=" "/usr/share/applications/${desktop_file}.desktop" | head -1 | cut -d'=' -f2-
    elif [ -f "$HOME/.local/share/applications/${desktop_file}.desktop" ]; then
        grep "^Name=" "$HOME/.local/share/applications/${desktop_file}.desktop" | head -1 | cut -d'=' -f2-
    else
        echo "$desktop_file"
    fi
}

APPS=(
    "firefox"
    "thunderbird"
    "gnome-calendar"
    "gnome-software"
    "org.gnome.eog"
    "gnome-control-center"
    "libreoffice"
    "org.gnome.AisleRiot"
    "gimp"
    "spotify"
    "org.gnome.Calculator"
    "code"
)

MENU_ITEMS=""
for app in "${APPS[@]}"; do
    if [ -f "/usr/share/applications/${app}.desktop" ] || [ -f "$HOME/.local/share/applications/${app}.desktop" ]; then
        name=$(get_app_name "$app")
        MENU_ITEMS+="${name}\x00icon\x1f${app}\n"
    fi
done

selected=$(echo -e "$MENU_ITEMS" | rofi -dmenu \
    -theme "$ROFI_THEME" \
    -p "🔍" \
    -show-icons \
    -drun-icon-theme "hicolor" \
    -no-custom \
    -markup-rows)

if [ -n "$selected" ]; then
    for app in "${APPS[@]}"; do
        name=$(get_app_name "$app")
        if [[ "$selected" == *"$name"* ]]; then
            gtk-launch "$app" &
            break
        fi
    done
fi
