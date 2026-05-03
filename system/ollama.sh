#!/bin/bash

TYPE=$(bash ~/dotfiles/system/detect.sh)

if [[ "$TYPE" == "desktop" ]]; then
  echo "==> Instalacja Ollama"

  if ! command -v ollama &> /dev/null; then
    curl -fsSL https://ollama.com/install.sh | sh
  fi

  systemctl enable --now ollama || true
fi