#!/usr/bin/env bash
set -e

DOTFILES="$HOME/dotfiles"

echo "🔗 Symlinking configs..."
mkdir -p ~/.config/{ghostty,nvim,lazygit}

ln -sf "$DOTFILES/zsh/zshrc"             ~/.zshrc
ln -sf "$DOTFILES/starship.toml"         ~/.config/starship.toml
ln -sf "$DOTFILES/ghostty/config"        ~/.config/ghostty/config
ln -sf "$DOTFILES/nvim/init.lua"         ~/.config/nvim/init.lua
[ -f "$DOTFILES/lazygit/config.yml" ] && ln -sf "$DOTFILES/lazygit/config.yml" ~/.config/lazygit/config.yml

echo "✅ Done. Restart your terminal."
