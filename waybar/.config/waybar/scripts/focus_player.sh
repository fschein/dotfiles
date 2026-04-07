#!/bin/bash

# Get media info
TITLE=$(playerctl metadata --format '{{title}}' 2>/dev/null)
PLAYER=$(playerctl metadata --format '{{playerName}}' 2>/dev/null | cut -d'.' -f1)

if [ -z "$TITLE" ]; then
    # If no title, just try to focus the player app by its class
    if [ -n "$PLAYER" ]; then
        hyprctl dispatch focuswindow "class:$PLAYER"
    fi
    exit 0
fi

# Try to find window by title match (case insensitive-ish or partial)
# We use jq to find the window address for better precision
WINDOW_ADDR=$(hyprctl clients -j | jq -r ".[] | select(.title | contains(\"$TITLE\")) | .address" | head -n 1)

if [ "$WINDOW_ADDR" != "null" ] && [ -n "$WINDOW_ADDR" ] && [ "$WINDOW_ADDR" != "" ]; then
    hyprctl dispatch focuswindow "address:$WINDOW_ADDR"
else
    # Fallback: Focus by class
    case "$PLAYER" in
        "spotify")
            hyprctl dispatch focuswindow "class:[Ss]potify"
            ;;
        "firefox")
            hyprctl dispatch focuswindow "class:[Ff]irefox"
            ;;
        *)
            hyprctl dispatch focuswindow "class:$PLAYER"
            ;;
    esac
fi
