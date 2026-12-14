#!/bin/bash
# Restore a new Mac. No sudo. Safe to re-run.
set -euo pipefail
cd "$(dirname "$0")"

link() {
  if [ -e "$HOME/$1" ] && [ ! -L "$HOME/$1" ]; then
    mv "$HOME/$1" "$HOME/$1.bak"
  fi
  ln -sf "$PWD/$1" "$HOME/$1"
}

# 1. Homebrew packages (Homebrew itself needs admin rights: install it from brew.sh first)
if command -v brew >/dev/null 2>&1; then
  brew bundle --file=Brewfile
else
  echo "Homebrew not found, skipping Brewfile. Install it from https://brew.sh and re-run."
fi

# 2. Symlinks (existing real files are moved to *.bak, so a fresh Mac's default .zshrc is replaced)
mkdir -p "$HOME/.gnupg" && chmod 700 "$HOME/.gnupg"
for f in .zshrc .zprofile .aliases .vimrc .gitconfig .gitignore_global .gnupg/gpg-agent.conf; do link "$f"; done

# 3. oh-my-zsh (KEEP_ZSHRC: never touch our synced .zshrc; no shell switch, no zsh launch)
if [ ! -d "$HOME/.oh-my-zsh" ]; then
  RUNZSH=no KEEP_ZSHRC=yes CHSH=no \
    sh -c "$(curl -fsSL https://raw.githubusercontent.com/ohmyzsh/ohmyzsh/master/tools/install.sh)"
fi

# 4. Local git identity (work email, signing key): never committed
if [ ! -f "$HOME/.gitconfig.local" ]; then
  cp .gitconfig.local.example "$HOME/.gitconfig.local"
  echo "Edit ~/.gitconfig.local (email, signing key)."
fi

# 5. pick up the symlinked gpg-agent.conf (pinentry-mac)
gpgconf --kill gpg-agent 2>/dev/null || true

echo "Done. Restore ~/.ssh and your GPG key from your password manager, then open a new terminal."
