#!/bin/bash

CONFIG="$HOME/.config/wofi/config"
STYLE="$HOME/.config/wofi/style.css"
KEYS="$HOME/.config/hypr/keys.txt"

wofi --dmenu \
     --prompt "Hyprland Keybinds" \
     --style "$STYLE" \
     --conf "$CONFIG" \
     < "$KEYS"