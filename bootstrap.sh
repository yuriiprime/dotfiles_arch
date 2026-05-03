#!/bin/bash
set -e

echo "==> BOOTSTRAP START"

source ./packages.sh

bash system/docker.sh
bash system/snapshots.sh
bash system/tailscale.sh
bash system/syncthing.sh
bash system/flatpak.sh
bash system/ollama.sh
bash system/intel-arc.sh

bash ./link.sh

echo "==> DONE"
echo "➡️ Wyloguj się i wybierz Hyprland"