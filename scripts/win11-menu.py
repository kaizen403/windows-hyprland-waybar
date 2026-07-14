#!/usr/bin/env python3

import os
import sys
import json
import glob
from pathlib import Path

PINNED_APPS = [
    ("🌐", "Firefox", "firefox"),
    ("📁", "Files", "nautilus"),
    ("📝", "Text Editor", "gedit"),
    ("🖼️", "Image Viewer", "eog"),
    ("🎵", "Music", "rhythmbox"),
    ("📊", "Calculator", "gnome-calculator"),
    ("📅", "Calendar", "gnome-calendar"),
    ("📧", "Mail", "thunderbird"),
    ("🎬", "Video", "totem"),
    ("⚙️", "Settings", "gnome-control-center"),
    ("🗂️", "Files", "nautilus"),
    ("🔍", "Search", "rofi -show drun"),
]


def get_recent_files():
    files = []
    recent_file = Path.home() / ".local/share/recently-used.xbel"

    if recent_file.exists():
        content = recent_file.read_text()
        import re

        urls = re.findall(r'file://([^"]+)', content)
        for url in urls[:6]:
            decoded = url.replace("%20", " ")
            name = Path(decoded).name
            files.append(("📄", name, decoded))

    return files if files else [("📄", "No recent files", "")]


def output_rofi():
    print("\x00prompt\x1f🔍 Search")
    print("\x00markup-rows\x1ftrue")
    print("\x00message\x1f<b>Pinned Apps</b>")

    for icon, name, cmd in PINNED_APPS:
        print(f"{icon}  {name}")

    print("\x00message\x1f<b>Recommended</b>")

    for icon, name, path in get_recent_files():
        print(f"{icon}  {name}")


def handle_selection(selected):
    selected = selected.strip()

    for icon, name, cmd in PINNED_APPS:
        if selected == f"{icon}  {name}":
            os.system(f"{cmd} &")
            return

    if selected.startswith("📄"):
        filename = selected[4:].strip()
        os.system(
            f"xdg-open '{filename}' 2>/dev/null || notify-send 'Could not open: {filename}'"
        )


if __name__ == "__main__":
    if len(sys.argv) > 1:
        handle_selection(sys.argv[1])
    else:
        output_rofi()
