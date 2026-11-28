#!/usr/bin/env bash

set -euo pipefail

echo "syncing dmenu config..."
cp ~/.local/bin/dmenu-run dmenu/
cp ~/Public/suckless/dmenu/* dmenu/
if [[ -e ./dmenu/.git ]]; then 
	rm -rf ./dmenu/.git
fi 

echo "syncing neovim config..."
cp -r ~/.config/nvim/* nvim/
rm -rf ./nvim/lazy-lock.json

echo "syncing qutebrowser config..."
cp -r ~/.config/qutebrowser/* qutebrowser/
rm -rf ./qutebrowser/quickmarks

echo "syncing st config..."
cp ~/Public/suckless/st/* st/
if [[ -e ./st/.git ]]; then 
	rm -rf ./st/.git
fi

echo "syncing sway config..."
cp ~/.config/sway/config sway/

echo "syncing tmux config..."
cp ~/.tmux.conf tmux/

echo "syncing waybar config..."
cp -r ~/.config/waybar/* waybar/

echo "syncing zsh config..."
cp ~/.zshrc zsh/
