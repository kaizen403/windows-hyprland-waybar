#!/bin/bash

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
)

ROFI_THEME="${HOME}/.config/waybar/scripts/win11-grid.rasi"

show_pinned() {
    for app in "${APPS[@]}"; do
        if [ -f "/usr/share/applications/${app}.desktop" ] || [ -f "$HOME/.local/share/applications/${app}.desktop" ]; then
            echo "$app"
        fi
    done
}

selected=$(show_pinned | rofi -dmenu \
    -theme "$ROFI_THEME" \
    -p "🔍  Type here to search" \
    -show-icons \
    -drun-icon-theme "Adwaita" \
    -no-custom)

if [ -n "$selected" ]; then
    gtk-launch "$selected" &
fi
