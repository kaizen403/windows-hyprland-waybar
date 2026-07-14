#!/usr/bin/env bash

current=$(asusctl profile get 2>/dev/null | head -1 | sed 's/Active profile: //')

if [ -z "$current" ]; then
    echo '{"text": "──", "tooltip": "Profile unavailable", "class": "error"}'
    exit 0
fi

case "$current" in
    Quiet)       class="quiet" ;;
    Balanced)    class="balanced" ;;
    Performance) class="performance" ;;
    *)           class="unknown" ;;
esac

tooltip="Power Profile: ${current}"

echo "{\"text\": \" \", \"tooltip\": \"${tooltip}\", \"class\": \"${class}\"}"
