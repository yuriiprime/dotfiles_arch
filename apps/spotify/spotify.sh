#!/bin/bash
exec spotify \
  --enable-features=UseOzonePlatform \
  --ozone-platform=wayland \
  "$@"