#!/bin/bash

DOTFILES_DIR="$(cd "$(dirname "$0")" && pwd)"

ln -sf $DOTFILES_DIR/.zshrc ~/.zshrc
ln -sf $DOTFILES_DIR/.gitconfig ~/.gitconfig
ln -sf $DOTFILES_DIR/.aliases ~/.aliases
ln -sf $DOTFILES_DIR/.exports ~/.exports
ln -sf $DOTFILES_DIR/.functions ~/.functions

mkdir -p ~/.ssh
cp -n $DOTFILES_DIR/ssh/config ~/.ssh/config 2>/dev/null || true

echo "🔗 Symlinks created!"
