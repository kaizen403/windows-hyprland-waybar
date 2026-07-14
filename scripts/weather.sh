#!/usr/bin/env bash

get_icon() {
    case "$1" in
        "113") echo "󰖙" ;;
        "116") echo "󰖕" ;;
        "119") echo "󰖐" ;;
        "122") echo "󰖐" ;;
        "143"|"248"|"260") echo "󰖑" ;;
        "176"|"263"|"266"|"293"|"296") echo "󰖗" ;;
        "299"|"302"|"305"|"308"|"311"|"314"|"317") echo "󰖖" ;;
        "320"|"323"|"326"|"329"|"332"|"335"|"338"|"350"|"368"|"371"|"374"|"377") echo "󰖘" ;;
        "200"|"386"|"389"|"392"|"395") echo "󰖓" ;;
        *) echo "󰖙" ;;
    esac
}

data=$(curl -sf "wttr.in/?format=j1" 2>/dev/null)

if [ -z "$data" ]; then
    echo '{"text": "──", "tooltip": "Weather unavailable", "class": "error"}'
    exit 0
fi

temp=$(echo "$data" | jq -r '.current_condition[0].temp_C')
feels=$(echo "$data" | jq -r '.current_condition[0].FeelsLikeC')
desc=$(echo "$data" | jq -r '.current_condition[0].weatherDesc[0].value')
code=$(echo "$data" | jq -r '.current_condition[0].weatherCode')
humidity=$(echo "$data" | jq -r '.current_condition[0].humidity')
wind=$(echo "$data" | jq -r '.current_condition[0].windspeedKmph')
location=$(echo "$data" | jq -r '.nearest_area[0].areaName[0].value')

icon=$(get_icon "$code")

tooltip="${location}\n${desc}\nFeels like: ${feels}°C\nHumidity: ${humidity}%\nWind: ${wind} km/h"

echo "{\"text\": \"${icon} ${temp}°C\", \"tooltip\": \"${tooltip}\", \"class\": \"weather\"}"
