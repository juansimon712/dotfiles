#!/usr/bin/env bash
set -e

DOTFILES="$(cd "$(dirname "$0")" && pwd)"

link() {
  src="$DOTFILES/$1"
  dest="$HOME/$2"
  if [ -e "$dest" ] && [ ! -L "$dest" ]; then
    mv "$dest" "${dest}.bak"
    echo "Backed up $dest -> ${dest}.bak"
  fi
  if [ ! -L "$dest" ]; then
    ln -sf "$src" "$dest"
    echo "Linked $src -> $dest"
  fi
}

link ".config/hypr" ".config/hypr"
link ".config/waybar" ".config/waybar"
link ".config/rofi" ".config/rofi"
link ".config/swaync" ".config/swaync"
link ".config/wlogout" ".config/wlogout"
link ".config/btop" ".config/btop"
link ".config/cava" ".config/cava"
link ".config/ghostty" ".config/ghostty"
link ".config/Kvantum" ".config/Kvantum"
link ".config/fastfetch" ".config/fastfetch"
link ".config/Thunar" ".config/Thunar"
link ".config/gtk-3.0" ".config/gtk-3.0"
link ".config/gtk-4.0" ".config/gtk-4.0"
link ".config/audacious" ".config/audacious"
link ".config/kitty" ".config/kitty"
link ".config/mimeapps.list" ".config/mimeapps.list"

link "home/.zshrc" ".zshrc"
link "home/.bashrc" ".bashrc"
link "home/.p10k.zsh" ".p10k.zsh"

echo "Done! Restart your shell or run 'source ~/.zshrc' to apply changes."
