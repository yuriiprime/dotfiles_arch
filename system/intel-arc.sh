#!/bin/bash

HOST=$(hostname)

if [[ "$HOST" == "desktop" ]]; then
  echo "==> Intel Arc A750 setup"

  # moduły kernela
  echo "i915" | sudo tee /etc/modules-load.d/i915.conf

  # opcje (stabilność + performance)
  echo "options i915 enable_guc=3" | sudo tee /etc/modprobe.d/i915.conf

  # VAAPI + Vulkan info
  echo "==> Test:"
  echo "vainfo"
  echo "vulkaninfo | less"

  echo "==> Intel Arc ready"
fi