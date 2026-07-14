#!/bin/bash

ROFI_THEME="${HOME}/.config/waybar/scripts/win11-drun.rasi"

rofi -show drun \
    -theme "$ROFI_THEME" \
    -show-icons \
    -drun-display-format "{name}" \
    -modi "drun" \
    -display-drun ""
