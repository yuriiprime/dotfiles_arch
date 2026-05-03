#!/bin/bash

TYPE=$(bash ~/dotfiles/system/detect.sh)

if [[ "$TYPE" != "laptop" ]]; then
  echo "To nie jest laptop — pomijam mobile mode"
  exit 0
fi

echo "==> MOBILE MODE"

echo powersave | sudo tee /sys/devices/system/cpu/cpu*/cpufreq/scaling_governor

rfkill block bluetooth || true