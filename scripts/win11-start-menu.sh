#!/bin/bash

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
ROFI_THEME="${SCRIPT_DIR}/win11-start-compat.rasi"

get_recent_files() {
    local files=""
    local count=0
    
    if [ -f ~/.local/share/recently-used.xbel ]; then
        while IFS= read -r line && [ $count -lt 6 ]; do
            if [[ $line =~ file://([^\"]+) ]]; then
                local url="${BASH_REMATCH[1]}"
                local decoded=$(echo "$url" | python3 -c "import sys,urllib.parse; print(urllib.parse.unquote(sys.stdin.read().strip()))" 2>/dev/null || echo "$url")
                local name=$(basename "$decoded")
                if [ -n "$name" ]; then
                    files+="📄  $name
"
                    ((count++))
                fi
            fi
        done < ~/.local/share/recently-used.xbel
    fi
    
    if [ $count -eq 0 ]; then
        files="📄  No recent files
"
    fi
    
    echo "$files"
}

show_menu() {
    local items=""
    
    items+="🌐  Firefox
"
    items+="📧  Mail
"
    items+="📅  Calendar
"
    items+="🛒  Store
"
    items+="🖼️  Photos
"
    items+="⚙️  Settings
"
    items+="📊  Office
"
    items+="🎮  Solitaire
"
    items+="🎨  Creative
"
    items+="🎵  Spotify
"
    items+="🎬  Disney+
"
    items+="🎮  Xbox
"
    items+="✂️  Clipchamp
"
    items+="📺  Prime Video
"
    items+="📷  Instagram
"
    items+="🎵  TikTok
"
    items+="👥  Facebook
"
    items+="🧮  Calculator
"
    
    echo "$items"
}

handle_selection() {
    local selected="$1"
    
    case "$selected" in
        "🌐  Firefox") firefox & ;;
        "📧  Mail") thunderbird & ;;
        "📅  Calendar") gnome-calendar & ;;
        "🛒  Store") gnome-software & ;;
        "🖼️  Photos") eog & ;;
        "⚙️  Settings") gnome-control-center & ;;
        "📊  Office") libreoffice & ;;
        "🎮  Solitaire") aisleriot & ;;
        "🎨  Creative") gimp & ;;
        "🎵  Spotify") spotify & ;;
        "🎬  Disney+") firefox disneyplus.com & ;;
        "🎮  Xbox") firefox xbox.com & ;;
        "✂️  Clipchamp") firefox clipchamp.com & ;;
        "📺  Prime Video") firefox primevideo.com & ;;
        "📷  Instagram") firefox instagram.com & ;;
        "🎵  TikTok") firefox tiktok.com & ;;
        "👥  Facebook") firefox facebook.com & ;;
        "🧮  Calculator") gnome-calculator & ;;
        📄*)
            local filename="${selected#📄  }"
            xdg-open "$filename" 2>/dev/null || notify-send "Could not open: $filename"
            ;;
    esac
}

selected=$(show_menu | rofi -dmenu \
    -theme "$ROFI_THEME" \
    -p "🔍" \
    -mesg "Type to search apps" \
    -no-custom \
    -select-row 0)

[ -n "$selected" ] && handle_selection "$selected"
