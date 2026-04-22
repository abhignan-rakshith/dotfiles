#!/usr/bin/env bash
set -e

echo "📦 Installing Homebrew packages..."

# Check Homebrew
if ! command -v brew &> /dev/null; then
  echo "❌ Homebrew not installed. Install from https://brew.sh first."
  exit 1
fi

# Terminal + font
brew install --cask ghostty
brew install --cask font-fira-code-nerd-font

# Shell + prompt
brew install starship zsh-autosuggestions zsh-syntax-highlighting

# Editor + tools
brew install neovim tree-sitter-cli ripgrep fd fzf bat eza zoxide lazygit

# C/C++ toolchain
brew install llvm cmake

echo "✅ All packages installed. Run ./install.sh next."
