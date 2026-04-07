#!/bin/bash

# ~/.config/hypr/scripts/wallpaper.sh
# Script inteligente para aplicar wallpapers baseados na resolução e porta (HDMI vs DP/USB-C)

LAPTOP_WP="/home/schein/Pictures/Wallpapers/laptop.jpg"
ULTRAWIDE_WP="/home/schein/Pictures/Wallpapers/ultrawide.png"
OFFICE_WP="/home/schein/Pictures/Wallpapers/monitor.jpg"

# 1. Sempre aplicar eDP-1
hyprctl hyprpaper wallpaper "eDP-1,$LAPTOP_WP"

# 2. Obter lista de monitores conectados (exceto o notebook)
MONITORS=$(hyprctl monitors | grep "Monitor " | awk '{print $2}' | grep -v "eDP-1")

for MON in $MONITORS; do
    # Obter resolução deste monitor específico
    RES=$(hyprctl monitors | grep -A 1 "Monitor $MON" | grep -oP '\d+x\d+' | head -n 1)

    if [[ "$RES" == "2560x1080" ]]; then
        # Home (Ultrawide)
        hyprctl hyprpaper wallpaper "$MON,$ULTRAWIDE_WP"
    elif [[ "$RES" == "1920x1080" ]]; then
        # Office (Monitor padrão)
        hyprctl hyprpaper wallpaper "$MON,$OFFICE_WP"
    fi
done
