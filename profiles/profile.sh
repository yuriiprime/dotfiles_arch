#!/bin/bash

MODE=$1

if [[ -z "$MODE" ]]; then
  echo "Użycie: profile {gaming|work|mobile}"
  exit 1
fi

case "$MODE" in
  gaming)
    bash ~/dotfiles/profiles/gaming.sh
    ;;
  work)
    bash ~/dotfiles/profiles/work.sh
    ;;
  mobile)
    bash ~/dotfiles/profiles/mobile.sh
    ;;
  *)
    echo "Nieznany profil"
    ;;
esac