#!/bin/bash
# Teclado US Internacional
setxkbmap us intl

# Forçar modo escuro nos apps GTK/Qt/Electron
export GTK_THEME=Adwaita:dark
export ELECTRON_FORCE_WINDOW_APPEARANCE=dark
export QT_QPA_PLATFORMTHEME=qt5ct
