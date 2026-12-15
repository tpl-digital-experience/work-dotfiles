#!/bin/sh
# Admin-only steps. Run as an admin, e.g.:
#   su adminuser -c 'curl -fsSL https://raw.githubusercontent.com/tpl-digital-experience/work-dotfiles/main/admin-steps.sh | sh'
# Installs the Xcode command line tools without a GUI dialog. Safe to run twice.
set -eu

if xcode-select -p >/dev/null 2>&1; then
  echo "Xcode command line tools already installed."
  exit 0
fi

marker=/tmp/.com.apple.dt.CommandLineTools.installondemand.in-progress
sudo touch "$marker"
label=$(softwareupdate -l 2>/dev/null | sed -n 's/^\* Label: \(Command Line Tools.*\)$/\1/p' | sort -V | tail -1)
if [ -z "$label" ]; then
  sudo rm -f "$marker"
  echo "Could not find the command line tools update. Run: xcode-select --install" >&2
  exit 1
fi
sudo softwareupdate -i "$label"
sudo rm -f "$marker"
echo "Done. Now run bootstrap.sh as your normal user."
