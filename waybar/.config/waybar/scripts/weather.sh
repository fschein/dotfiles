#!/bin/sh
BSSIDS="$(nmcli device wifi list |
    awk 'NR>1 {if ($1 != "*") {print $1}}' |
    tr -d ":" |
    tr "\n" ",")"

LOC=""
REQUEST_GEO="$(curl -s http://openwifi.su/api/v1/bssids/"$BSSIDS")"
if [[ "$(jq ".count_results" <<< "$REQUEST_GEO")" -gt 0 ]] ; then
    LAT="$(jq ".lat" <<< "$REQUEST_GEO")"
    LON="$(jq ".lon" <<< "$REQUEST_GEO")"
    LOC="$LAT,$LON"
fi

# Get condition and temperature separately for better icon mapping
condition=$(curl -s "https://wttr.in/$LOC?format=%C")
temp=$(curl -s "https://wttr.in/$LOC?format=%t" | sed 's/+//g')

case "$condition" in
    "Clear"|"Sunny") icon="󰖙" ;;
    "Partly cloudy") icon="󰖗" ;;
    "Cloudy") icon="󰖐" ;;
    "Overcast") icon="󰖐" ;;
    "Mist"|"Fog"|"Freezing fog") icon="󰖑" ;;
    "Patchy rain"*|"Light rain"*|"Patchy light rain"*) icon="󰖖" ;;
    "Moderate rain"*|"Heavy rain"*) icon="󰖖" ;;
    "Thundery"*) icon="󰖓" ;;
    "Snow"*) icon="󰼶" ;;
    *) icon="󰖕" ;;
esac

text="$icon $temp"
tooltip="$(curl -s "https://wttr.in/$LOC?0QT" |
    sed 's/\\/\\\\/g' |
    sed ':a;N;$!ba;s/\n/\\n/g' |
    sed 's/"/\\"/g')"

if ! grep -q "Unknown location" <<< "$condition"; then
    echo "{\"text\": \"$text\", \"tooltip\": \"<tt>$tooltip</tt>\", \"class\": \"weather\"}"
fi

