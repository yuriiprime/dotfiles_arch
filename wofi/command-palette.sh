#!/bin/bash

CONFIG="$HOME/.config/wofi/config"
STYLE="$HOME/.config/wofi/style.css"
CMDS="$HOME/.config/wofi/commands.txt"

CHOICE=$(wofi --dmenu \
  --prompt "Command Palette" \
  --style "$STYLE" \
  --conf "$CONFIG" \
  < "$CMDS")

case "$CHOICE" in
  "🖥 Terminal")
    alacritty
    ;;
  "🌐 Browser")
    firefox
    ;;
  "🎮 Steam")
    steam
    ;;
  "📝 Obsidian")
    obsidian
    ;;
  "💬 Discord")
    discord
    ;;
  "🎵 Spotify")
    spotify
    ;;

  "⚙️ Restart Hyprland")
    hyprctl dispatch exit
    ;;
  "🔄 Reload config")
    hyprctl reload
    ;;

  "🔋 Profile: Mobile")
    profile mobile
    ;;
  "💻 Profile: Work")
    profile work
    ;;
  "🎮 Profile: Gaming")
    profile gaming
    ;;

  "🌐 Tailscale up")
    alacritty -e sudo tailscale up
    ;;
  "📡 Tailscale status")
    alacritty -e tailscale status
    ;;

  "🧠 Ollama (desktop)")
    alacritty -e ollama run llama3
    ;;
esac