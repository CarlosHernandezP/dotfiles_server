#!/usr/bin/env bash

set -e

echo "🔧 Installing zsh + tools..."

# Detect package manager
if command -v apt >/dev/null; then
  sudo apt update
  sudo apt install -y zsh git
elif command -v dnf >/dev/null; then
  sudo dnf install -y zsh git
fi

# Install fzf (portable)
if [ ! -d "$HOME/.fzf" ]; then
  git clone --depth 1 https://github.com/junegunn/fzf.git ~/.fzf
  ~/.fzf/install --key-bindings --completion --no-update-rc
fi

# Install plugins
mkdir -p ~/.zsh

if [ ! -d ~/.zsh/zsh-autosuggestions ]; then
  git clone https://github.com/zsh-users/zsh-autosuggestions \
    ~/.zsh/zsh-autosuggestions
fi

if [ ! -d ~/.zsh/zsh-syntax-highlighting ]; then
  git clone https://github.com/zsh-users/zsh-syntax-highlighting \
    ~/.zsh/zsh-syntax-highlighting
fi

# Backup old config
[ -f ~/.zshrc ] && mv ~/.zshrc ~/.zshrc.backup

# Copy new config
cp zshrc ~/.zshrc
cp aliases ~/.aliases

# Set zsh as default shell
if command -v usermod >/dev/null; then
  sudo usermod --shell /usr/bin/zsh "$USER"
fi

echo "✅ Done. Restart your shell:"
echo "exec zsh"
