#!/bin/bash

TYPE=$(bash ~/dotfiles/system/detect.sh)

case "$TYPE" in
  laptop)
    hyprctl keyword source ~/.config/hypr/monitors/laptop.conf
    hyprctl keyword source ~/dotfiles/hosts/laptop/hypr.conf
    ;;
  desktop)
    hyprctl keyword source ~/.config/hypr/monitors/desktop.conf
    hyprctl keyword source ~/dotfiles/hosts/desktop/hypr.conf
    ;;
  *)
    echo "Unknown hardware profile"
    ;;
esac