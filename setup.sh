#!/usr/bin/env bash
set -e

DOTFILES_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"

sudo pacman -S i3-wm polybar redshift firefox alacritty zsh neovim

mkdir -p ~/.config
mkdir -p ~/.local/share/fonts

cd "$DOTFILES_DIR"

[ -f .zshrc ] && cp .zshrc ~/
[ -d alacritty ] && cp -r alacritty ~/.config/
[ -d i3 ] && cp -r i3 ~/.config/
[ -d polybar ] && cp -r polybar ~/.config/
[ -d nvim ] && cp -r nvim ~/.config/
[ -f redshift.conf ] && cp redshift.conf ~/.config/
[ -f user-dirs.dirs ] && cp user-dirs.dirs ~/.config/

if [ -d fonts ]; then
    cp -r fonts/* ~/.local/share/fonts/
    fc-cache -fv
fi

mkdir -p ~/books ~/documents ~/downloads ~/media/ ~/src ~/notes ~/www

if [ -f "$DOTFILES_DIR/compose.yaml" ]; then
    cp "$DOTFILES_DIR/compose.yaml" ~/media/
fi
