#!/bin/bash
exec obsidian \
  --enable-features=UseOzonePlatform \
  --ozone-platform=wayland \
  "$@"