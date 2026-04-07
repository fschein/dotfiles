#!/usr/bin/env bash

# Use wofi to select a wireless network
# Requirements: nmcli, wofi

notify-send "Wi-Fi Scan" "Scanning for available networks..."
# Get a list of available networks
networks=$(nmcli -t -f "SSID,SECURITY,BARS" device wifi list | grep -v '^--' | sort -u -t ":" -k 1,1)

if [[ -z "$networks" ]]; then
    notify-send "Wi-Fi Error" "No networks found."
    exit 1
fi

# Form the list for wofi
# Format: "SSID (Security) [Bars]"
formatted_networks=$(echo "$networks" | while IFS=":" read -r ssid security bars; do
    echo "$ssid ($security) $bars"
done)

# Select a network
chosen_network_full=$(echo "$formatted_networks" | wofi --dmenu --prompt "Select Wi-Fi Network:" --width 400 --height 300 --cache-file /dev/null)

if [[ -z "$chosen_network_full" ]]; then
    exit 0
fi

# Extract the SSID
chosen_network=$(echo "$chosen_network_full" | sed 's/ (.*//')

# Check if already connected
current_ssid=$(nmcli -t -f active,ssid dev wifi | grep '^yes' | cut -d: -f2)

if [[ "$chosen_network" == "$current_ssid" ]]; then
    notify-send "Wi-Fi" "Already connected to $chosen_network."
    exit 0
fi

# Check security
security=$(echo "$networks" | grep "^$chosen_network:" | cut -d: -f2)

if [[ "$security" == "--" ]]; then
    # Open network, connect directly
    nmcli device wifi connect "$chosen_network"
else
    # Secured network, ask for password
    password=$(wofi --dmenu --prompt "Enter password for $chosen_network:" --password --width 400 --height 100 --cache-file /dev/null)
    
    if [[ -z "$password" ]]; then
        exit 0
    fi
    
    nmcli device wifi connect "$chosen_network" password "$password"
fi

if [[ $? -eq 0 ]]; then
    notify-send "Wi-Fi Success" "Connected to $chosen_network."
else
    notify-send "Wi-Fi Error" "Failed to connect to $chosen_network."
fi
