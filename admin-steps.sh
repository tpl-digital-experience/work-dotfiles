#!/bin/sh
# The only steps that need admin rights. bootstrap.sh runs this for you through
# `su ADMIN -c "sudo sh ..."` and asks for the admin password. Run it yourself:
#   su ADMIN -c 'curl -fsSL https://raw.githubusercontent.com/tpl-digital-experience/work-dotfiles/main/admin-steps.sh | sudo sh -s -- NORMALUSER'
# 1. Installs the Xcode command line tools (no dialog).
# 2. Creates /opt/homebrew owned by NORMALUSER, so Homebrew needs no sudo and
#    uses ready-made downloads. Safe to run twice.
set -eu
TARGET=${1:?usage: admin-steps.sh NORMALUSER}
id "$TARGET" >/dev/null 2>&1 || { echo "No such user: $TARGET" >&2; exit 1; }
SUDO=; [ "$(id -u)" = 0 ] || SUDO=sudo

if xcode-select -p >/dev/null 2>&1; then
  echo "Xcode command line tools already installed."
else
  marker=/tmp/.com.apple.dt.CommandLineTools.installondemand.in-progress
  $SUDO touch "$marker"
  label=$(softwareupdate -l 2>/dev/null | sed -n 's/^\* Label: \(Command Line Tools.*\)$/\1/p' | sort -V | tail -1)
  if [ -z "$label" ]; then
    $SUDO rm -f "$marker"
    echo "Could not find the command line tools update. Run: xcode-select --install" >&2
    exit 1
  fi
  $SUDO softwareupdate -i "$label"
  $SUDO rm -f "$marker"
fi

$SUDO mkdir -p /opt/homebrew
$SUDO chown -R "$TARGET":staff /opt/homebrew
echo "Admin steps done for $TARGET."
