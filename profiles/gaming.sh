#!/bin/bash

TYPE=$(bash ~/dotfiles/system/detect.sh)

echo "==> GAMING MODE ($TYPE)"

echo performance | sudo tee /sys/devices/system/cpu/cpu*/cpufreq/scaling_governor

systemctl --user stop syncthing || true

# tylko desktop boost
if [[ "$TYPE" == "desktop" ]]; then
  export LIBVA_DRIVER_NAME=iHD
  export MANGOHUD=1
fi