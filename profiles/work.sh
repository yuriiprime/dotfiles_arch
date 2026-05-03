#!/bin/bash

echo "==> WORK MODE"

# CPU balanced
echo schedutil | sudo tee /sys/devices/system/cpu/cpu*/cpufreq/scaling_governor

# włącz usługi
systemctl --user start syncthing
systemctl --user start tailscaled || true

# wyłącz overlay
unset MANGOHUD

echo "➡️ Work mode aktywny"