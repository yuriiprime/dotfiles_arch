#!/bin/bash

# detect laptop
if [ -d /sys/class/power_supply/BAT0 ]; then
  echo "laptop"
  exit 0
fi

# detect intel arc
if lspci | grep -qi "Intel Corporation.*Arc"; then
  echo "desktop"
  exit 0
fi

echo "unknown"