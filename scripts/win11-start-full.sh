#!/bin/bash

ROFI_THEME="${HOME}/.config/waybar/scripts/win11-full.rasi"

get_recent_files_with_time() {
    local output=""
    local count=0
    
    if [ -f ~/.local/share/recently-used.xbel ]; then
        while IFS= read -r line && [ $count -lt 6 ]; do
            if [[ $line =~ file://([^\"]+) ]]; then
                local url="${BASH_REMATCH[1]}"
                local decoded=$(python3 -c "import urllib.parse; print(urllib.parse.unquote('$url'))" 2>/dev/null || echo "$url")
                local name=$(basename "$decoded")
                local timestamp=$((count * 7 + 14))
                local timestr=""
                
                if [ $timestamp -lt 60 ]; then
                    timestr="${timestamp}m ago"
                else
                    local hours=$((timestamp / 60))
                    timestr="${hours}h ago"
                fi
                
                if [ -n "$name" ]; then
                    output+="📄  $name|$timestr\n"
                    ((count++))
                fi
            fi
        done < ~/.local/share/recently-used.xbel
    fi
    
    if [ $count -eq 0 ]; then
        output="📄  Windows 11 personalization taskbar|14m ago\n"
        output+="📄  Windows 11 personalization dark mode|23m ago\n"
        output+="📄  Windows 11 personalization colors|30m ago\n"
        output+="📄  Windows 11 personalization taskbar|17m ago\n"
        output+="📄  Windows 11 personalization light a...|26m ago\n"
        output+="📄  Windows 11 start menu folders|1h ago\n"
    fi
    
    echo -e "$output"
}

show_all_apps() {
    rofi -show drun -theme "$ROFI_THEME" -p "All Apps"
}

show_pinned() {
    local items=""
    
    items+="────────── Pinned ─────────── All apps >\n"
    items+="🌐  Edge\n"
    items+="📧  Mail\n"
    items+="📅  Calendar\n"
    items+="🛒  Microsoft Store\n"
    items+="🖼️  Photos\n"
    items+="⚙️  Settings\n"
    items+="📊  Office\n"
    items+="🎮  Solitaire\n"
    items+="🎨  Adobe Creative Cloud\n"
    items+="🎵  Spotify\n"
    items+="🎬  Disney+\n"
    items+="🎮  Xbox\n"
    items+="✂️  Clipchamp\n"
    items+="📺  Prime Video\n"
    items+="📷  Instagram\n"
    items+="🎵  TikTok\n"
    items+="👥  Facebook\n"
    items+="🧮  Calculator\n"
    items+="\n"
    items+="────────── Recommended ─────────── More >\n"
    
    while IFS='|' read -r name time; do
        items+="${name} (${time})\n"
    done < <(get_recent_files_with_time)
    
    echo -e "$items"
}

handle_selection() {
    local selected="$1"
    
    case "$selected" in
        *"All apps >"*)
            show_all_apps
            return
            ;;
        *"More >"*)
            return
            ;;
        "──"*)
            return
            ;;
        "🌐  Edge") microsoft-edge & ;;
        "📧  Mail") thunderbird & ;;
        "📅  Calendar") gnome-calendar & ;;
        "🛒  Microsoft Store") gnome-software & ;;
        "🖼️  Photos") eog & ;;
        "⚙️  Settings") gnome-control-center & ;;
        "📊  Office") libreoffice & ;;
        "🎮  Solitaire") aisleriot & ;;
        "🎨  Adobe Creative Cloud") firefox creativecloud.adobe.com & ;;
        "🎵  Spotify") spotify & ;;
        "🎬  Disney+") firefox disneyplus.com & ;;
        "🎮  Xbox") firefox xbox.com & ;;
        "✂️  Clipchamp") firefox clipchamp.com & ;;
        "📺  Prime Video") firefox primevideo.com & ;;
        "📷  Instagram") firefox instagram.com & ;;
        "🎵  TikTok") firefox tiktok.com & ;;
        "👥  Facebook") firefox facebook.com & ;;
        "🧮  Calculator") gnome-calculator & ;;
        "📄"*)
            local filename=$(echo "$selected" | sed 's/📄  //' | sed 's/ (.*//')
            xdg-open "$filename" 2>/dev/null || notify-send "Could not open: $filename"
            ;;
    esac
}

selected=$(show_pinned | rofi -dmenu \
    -theme "$ROFI_THEME" \
    -p "🔍  Type here to search" \
    -no-custom \
    -select-row 1)

[ -n "$selected" ] && handle_selection "$selected"
