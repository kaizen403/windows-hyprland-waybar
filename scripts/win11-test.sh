#!/bin/bash

rofi -show drun \
    -theme "${HOME}/.config/waybar/scripts/win11-minimal.rasi" \
    -show-icons \
    -icon-theme "hicolor" \
    -drun-display-format "{name}" \
    -display-drun ""
