#!/bin/sh
# Bootstrap the work Mac. Run from a terminal:
#   sh bootstrap.sh
# Installs Xcode CLT, Homebrew and chezmoi, then runs `chezmoi init --apply`:
# apps, brews, fish, tmux, starship, git config. No GitHub login, no secrets.
set -eu

step() { printf '\n==> %s\n' "$1"; }

# Run this as the person who owns the Mac, NOT through `su adminuser`. Under su,
# $HOME is the admin's home, so everything installs there, and the admin's
# keychain (never unlocked in your session) keeps asking to be reset.
# Admin-only steps are in admin-steps.sh; run that one with su instead.
CONSOLE_USER=$(stat -f %Su /dev/console)
if [ "$(id -un)" != "$CONSOLE_USER" ] && [ -z "${ALLOW_OTHER_USER:-}" ]; then
  echo "You are running as '$(id -un)', but '$CONSOLE_USER' is logged in." >&2
  echo "Run this as '$CONSOLE_USER' (no su). Admin-only steps: see admin-steps.sh in the README." >&2
  exit 1
fi

# No admin rights (or WORK_USER_MODE=1): no sudo, so Homebrew goes in ~/homebrew,
# apps go in ~/Applications, and the login shell is left alone.
USER_MODE=${WORK_USER_MODE:-}
if [ -z "$USER_MODE" ] && ! id -Gn | tr ' ' '\n' | grep -qx admin; then USER_MODE=1; fi
[ -n "$USER_MODE" ] && step "No admin rights: installing in your home folder, no sudo"

if ! xcode-select -p >/dev/null 2>&1; then
  if [ -n "$USER_MODE" ]; then
    echo "The Xcode command line tools are missing and need an admin to install." >&2
    echo "Ask IT to install them (or run: xcode-select --install), then run this again." >&2
    exit 1
  fi
  step "Installing Xcode command line tools (a dialog will open)"
  xcode-select --install
  printf 'Press return once the install has finished. '
  read -r _
fi

if [ -n "$USER_MODE" ]; then
  BREW_PREFIX=$HOME/homebrew
  if [ ! -x "$BREW_PREFIX/bin/brew" ]; then
    step "Installing Homebrew in $BREW_PREFIX"
    git clone --depth 1 https://github.com/Homebrew/brew "$BREW_PREFIX"
  fi
  export HOMEBREW_CASK_OPTS="--appdir=$HOME/Applications"
  mkdir -p "$HOME/Applications"
else
  if ! command -v brew >/dev/null 2>&1; then
    step "Installing Homebrew"
    /bin/bash -c "$(curl -fsSL https://raw.githubusercontent.com/Homebrew/install/HEAD/install.sh)"
  fi
  BREW_PREFIX=/opt/homebrew
  [ -d "$BREW_PREFIX" ] || BREW_PREFIX=/usr/local
fi
eval "$("$BREW_PREFIX/bin/brew" shellenv)"

step "Installing chezmoi"
brew install chezmoi

# On a re-run the checkout already exists, and `chezmoi init` only clones when
# there is none: it would apply a stale copy. Pull first.
if chezmoi git -- rev-parse --git-dir >/dev/null 2>&1; then
  step "Updating the existing checkout"
  chezmoi git -- pull --ff-only
fi
step "Running chezmoi init --apply"
chezmoi init --apply tpl-digital-experience/work-dotfiles

step "Done. Open a new terminal."
