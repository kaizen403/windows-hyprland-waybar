#!/bin/bash

rofi -modi drun -show drun \
    -show-icons \
    -icon-theme hicolor \
    -theme-str '* { font: "Segoe UI 11"; }' \
    -theme-str 'window { width: 640px; height: 600px; border-radius: 8px; background-color: #1f1f1f; }' \
    -theme-str 'mainbox { padding: 20px; }' \
    -theme-str 'inputbar { background-color: #2d2d2d; border-radius: 4px; padding: 12px; }' \
    -theme-str 'listview { columns: 6; lines: 4; spacing: 12px; }' \
    -theme-str 'element { padding: 16px; orientation: vertical; }' \
    -theme-str 'element-icon { size: 48px; }' \
    -theme-str 'element-text { horizontal-align: 0.5; }'
