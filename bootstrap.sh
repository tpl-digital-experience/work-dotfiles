#!/bin/sh
# Set up the work Mac. Run as the person who owns the Mac, with NO su:
#
#   /bin/sh -c "$(curl -fsSL https://raw.githubusercontent.com/tpl-digital-experience/work-dotfiles/main/bootstrap.sh)"
#
# Everything installs in your own home. The two steps that need admin rights
# (Xcode command line tools, a /opt/homebrew folder owned by you) ask for the
# admin's password, only when needed. Safe to run again.
set -eu

RAW=https://raw.githubusercontent.com/tpl-digital-experience/work-dotfiles/main
BREW=/opt/homebrew
step() { printf '\n==> %s\n' "$1"; }
die() { printf '!! %s\n' "$1" >&2; exit 1; }

ME=$(id -un)
[ "$ME" = "$(stat -f %Su /dev/console)" ] || die "Run this as the logged-in user, without su."

need_admin=
xcode-select -p >/dev/null 2>&1 || need_admin=1
[ -x "$BREW/bin/brew" ] || [ -w "$BREW" ] || need_admin=1

if [ -n "$need_admin" ]; then
  step "Admin rights are needed once (command line tools, $BREW)"
  if [ -z "${ADMIN_USER:-}" ]; then
    # The admin accounts on this Mac, other than you and root.
    admins=$(dscl . -read /Groups/admin GroupMembership | tr ' ' '\n' | grep -vE "^(GroupMembership:|root|$ME|_.*)$" || true)
    if [ "$(printf '%s\n' "$admins" | grep -c .)" = 1 ]; then
      ADMIN_USER=$admins
    else
      printf 'Admin username: '; read -r ADMIN_USER
    fi
  fi
  tmp=$(mktemp /tmp/work-admin.XXXXXX); chmod 755 "$tmp"
  curl -fsSL "$RAW/admin-steps.sh" -o "$tmp"
  echo "Enter the password for '$ADMIN_USER' (it may ask twice)."
  su "$ADMIN_USER" -c "sudo sh '$tmp' '$ME'" || { rm -f "$tmp"; die "Admin steps failed."; }
  rm -f "$tmp"
fi

[ -x "$BREW/bin/brew" ] || { step "Installing Homebrew"; git clone --depth 1 https://github.com/Homebrew/brew "$BREW"; }
eval "$("$BREW/bin/brew" shellenv)"

step "Installing chezmoi"
brew list chezmoi >/dev/null 2>&1 || brew install chezmoi

# `chezmoi init` only clones when there is no checkout, so pull on a re-run.
if chezmoi git -- rev-parse --git-dir >/dev/null 2>&1; then
  step "Updating the existing checkout"
  chezmoi git -- pull --ff-only
fi
step "Running chezmoi init --apply"
chezmoi init --apply tpl-digital-experience/work-dotfiles

step "Done. Quit Terminal and open it again."
