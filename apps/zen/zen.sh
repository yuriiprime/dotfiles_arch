#!/bin/bash
exec zen-browser \
  --enable-features=UseOzonePlatform \
  --ozone-platform=wayland \
  "$@"