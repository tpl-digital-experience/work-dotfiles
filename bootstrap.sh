#!/bin/sh
# Bootstrap the work Mac. Run from a terminal:
#   sh bootstrap.sh
# Installs Xcode CLT, Homebrew, chezmoi and gh, signs in to GitHub, then
# runs `chezmoi init --apply` to install the apps in .chezmoidata/packages.toml.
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

step "Installing chezmoi and gh"
brew install chezmoi gh

if ! gh auth status >/dev/null 2>&1; then
  step "Signing in to GitHub (the repo is private)"
  gh auth login --web --git-protocol https
fi
gh auth setup-git

step "Running chezmoi init --apply"
chezmoi init --apply tpl-digital-experience/work-dotfiles

step "Done. Open a new terminal."
