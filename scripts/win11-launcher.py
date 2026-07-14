#!/usr/bin/env python3

import os
import sys
import subprocess
from pathlib import Path

APPS = [
    ("🌐", "Firefox", "firefox"),
    ("📧", "Mail", "thunderbird"),
    ("📅", "Calendar", "gnome-calendar"),
    ("🛒", "Store", "gnome-software"),
    ("🖼️", "Photos", "eog"),
    ("⚙️", "Settings", "gnome-control-center"),
    ("📊", "Office", "libreoffice"),
    ("🎮", "Solitaire", "aisleriot"),
    ("🎨", "Creative", "gimp"),
    ("🎵", "Spotify", "spotify"),
    ("🎬", "Disney+", "firefox disneyplus.com"),
    ("🎮", "Xbox", "firefox xbox.com"),
    ("✂️", "Clipchamp", "firefox clipchamp.com"),
    ("📺", "Prime Video", "firefox primevideo.com"),
    ("📷", "Instagram", "firefox instagram.com"),
    ("🎵", "TikTok", "firefox tiktok.com"),
    ("👥", "Facebook", "firefox facebook.com"),
    ("🧮", "Calculator", "gnome-calculator"),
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
            files.append(name)

    return files if files else ["No recent files"]


def print_menu():
    print("\x00prompt\x1f🔍")
    print("\x00markup-rows\x1ftrue")

    print("<span size='12000' weight='bold'>    Pinned</span>")
    print("")

    for icon, name, cmd in APPS:
        print(f"{icon}  {name}")

    print("")
    print("<span size='12000' weight='bold'>    Recommended</span>")
    print("")

    for f in get_recent_files():
        print(f"📄  {f}")


def handle_selection(selected):
    selected = selected.strip()

    for icon, name, cmd in APPS:
        if f"{icon}  {name}" == selected:
            subprocess.Popen(
                cmd.split(), stdout=subprocess.DEVNULL, stderr=subprocess.DEVNULL
            )
            return

    if selected.startswith("📄"):
        filename = selected[4:].strip()
        subprocess.run(["xdg-open", filename])


if __name__ == "__main__":
    if len(sys.argv) > 1:
        handle_selection(sys.argv[1])
    else:
        print_menu()
