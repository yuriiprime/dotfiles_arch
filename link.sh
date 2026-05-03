#!/bin/bash
set -e

DOTFILES_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
USER_NAME="${SUDO_USER:-$USER}"

mkdir -p ~/.config ~/.local/share/applications

# Core config directories
ln -sf "$DOTFILES_DIR/hypr" ~/.config/hypr
ln -sf "$DOTFILES_DIR/waybar" ~/.config/waybar
ln -sf "$DOTFILES_DIR/alacritty" ~/.config/alacritty
ln -sf "$DOTFILES_DIR/zsh/.zshrc" ~/.zshrc
ln -sf ~/dotfiles/profiles/profile.sh ~/.local/bin/profile
chmod +x ~/.local/bin/profile
chmod +x ~/dotfiles/profiles/*.sh

# Make host-specific scripts executable
chmod +x "$DOTFILES_DIR/hypr/load-host.sh"

# Helper function to create .desktop files with user substitution
create_desktop_link() {
  local app_name=$1
  local src="$DOTFILES_DIR/apps/$app_name/$app_name.desktop"
  local dest="$HOME/.local/share/applications/$app_name.desktop"
  
  if [ -f "$src" ]; then
    sed "s|%u|$USER_NAME|g" "$src" > "$dest"
    chmod 644 "$dest"
  fi
}

# Create .desktop files with user substitution
create_desktop_link discord
create_desktop_link spotify
create_desktop_link obsidian
create_desktop_link zen
create_desktop_link steam

mkdir -p ~/.config/wofi

ln -sf ~/dotfiles/wofi/config ~/.config/wofi/config
ln -sf ~/dotfiles/wofi/style.css ~/.config/wofi/style.css
ln -sf ~/dotfiles/wofi/show-keys.sh ~/.config/wofi/show-keys.sh
ln -sf ~/dotfiles/wofi/commands.txt ~/.config/wofi/commands.txt
ln -sf ~/dotfiles/wofi/command-palette.sh ~/.config/wofi/command-palette.sh

chmod +x ~/.config/wofi/command-palette.sh
chmod +x ~/.config/wofi/show-keys.sh

# Load host-specific environment
if [ -f "$DOTFILES_DIR/hosts/$(hostname)/env" ]; then
  source "$DOTFILES_DIR/hosts/$(hostname)/env"
fi