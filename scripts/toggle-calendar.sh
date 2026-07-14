#!/usr/bin/env bash
if eww active-windows 2>/dev/null | grep -q "cal-popup"; then
    eww close cal-popup
else
    eww open cal-popup
fi
