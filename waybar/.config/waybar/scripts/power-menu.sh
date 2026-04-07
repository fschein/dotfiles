#!/bin/bash

# ~/.config/waybar/scripts/power-menu.sh

OPCOES=" Desligar\n Reiniciar\n󰍃 Sair (Logout)\n Bloquear"

ESCOLHA=$(echo -e "$OPCOES" | wofi --dmenu --prompt "Ação do Sistema:" --width 300 --height 250)

case "$ESCOLHA" in
    *Desligar)
        systemctl poweroff
        ;;
    *Reiniciar)
        systemctl reboot
        ;;
    *Sair*)
        hyprctl dispatch exit
        ;;
    *Bloquear)
        hyprlock
        ;;
esac
