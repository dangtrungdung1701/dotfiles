#!/bin/bash
set -e

echo "🚀 Installing Homebrew..."
if ! command -v brew &> /dev/null; then
  /bin/bash -c "$(curl -fsSL https://raw.githubusercontent.com/Homebrew/install/HEAD/install.sh)"
fi

echo "📦 Installing packages..."
brew bundle --file=./Brewfile

echo "📦 Installing cyber duck..."
bash ./scripts/install-cyberduck.sh

echo "🧠 Installing Oh My Zsh..."
if [ ! -d "$HOME/.oh-my-zsh" ]; then
  RUNZSH=no CHSH=no sh -c "$(curl -fsSL https://raw.githubusercontent.com/ohmyzsh/ohmyzsh/master/tools/install.sh)"
fi

echo "🔗 Linking dotfiles..."
bash ./symlink.sh


echo "✅ Done! Restart terminal."
