#!/bin/bash

sudo pacman -S --needed \
  hyprland waybar wofi alacritty \
  zsh git base-devel \
  neovim tmux btop htop fastfetch \
  docker docker-compose \
  kubectl helm terraform k9s \
  wl-clipboard grim slurp \
  network-manager-applet blueman \
  ttf-jetbrains-mono-nerd \
  mesa vulkan-intel intel-media-driver \
  libva-intel-driver libva-utils \
  vulkan-tools \
  steam gamemode mangohud \
  wine-staging winetricks \
  lib32-vulkan-intel lib32-mesa lib32-gamemode
  syncthing tailscale \
  snapper btrfs-progs grub-btrfs snap-pac \
  obsidian pandoc \
  texlive-basic texlive-latex texlive-latexextra \
  firefox thunderbird geary \
  discord nextcloud-client rustdesk \
  starship lazygit lazydocker chezmoi \
  httpie xh k6 vlc mpv \
  obs-studio flameshot flatpak

# AUR
if ! command -v yay &> /dev/null; then
  sudo pacman -S yay
fi

yay -S --needed \
  zen-browser-bin \
  zapzap \
  onlyoffice-bin \
  spotify \
  everforest-gtk-theme