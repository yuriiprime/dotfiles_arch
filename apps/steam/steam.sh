#!/bin/bash

exec steam \
  -gamepadui \
  -pipewire-dmabuf \
  "$@"