#!/bin/sh
# Bootstrap the work Mac. Run from a terminal:
#   sh bootstrap.sh
# Installs Xcode CLT, Homebrew and chezmoi, then runs `chezmoi init --apply`:
# apps, brews, fish, tmux, starship, git config. No GitHub login, no secrets.
set -eu

step() { printf '\n==> %s\n' "$1"; }

if ! xcode-select -p >/dev/null 2>&1; then
  step "Installing Xcode command line tools (a dialog will open)"
  xcode-select --install
  printf 'Press return once the install has finished. '
  read -r _
fi

if ! command -v brew >/dev/null 2>&1; then
  step "Installing Homebrew"
  /bin/bash -c "$(curl -fsSL https://raw.githubusercontent.com/Homebrew/install/HEAD/install.sh)"
fi
BREW_PREFIX=/opt/homebrew
[ -d "$BREW_PREFIX" ] || BREW_PREFIX=/usr/local
eval "$("$BREW_PREFIX/bin/brew" shellenv)"

step "Installing chezmoi"
brew install chezmoi

step "Running chezmoi init --apply"
chezmoi init --apply tpl-digital-experience/work-dotfiles

step "Done. Open a new terminal."
