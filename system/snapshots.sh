#!/bin/bash
set -e

sudo snapper -c root create-config /

sudo systemctl enable --now snapper-timeline.timer
sudo systemctl enable --now snapper-cleanup.timer

echo "==> Snapshots ready"