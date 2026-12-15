# work-dotfiles

chezmoi setup for the work Mac. It installs apps with Homebrew and nothing else.

Microsoft products (Office, Teams, Outlook, OneDrive, Edge, VS Code) are managed
by work. They are not here, and the install script fails if one is added.

## Install

On the work Mac, one line. It needs nothing installed first:

```sh
/bin/sh -c "$(curl -fsSL https://raw.githubusercontent.com/tpl-digital-experience/work-dotfiles/main/bootstrap.sh)"
```

It keeps zsh as your login shell and loads starship, zoxide, atuin, fzf and more
from `~/.config/zsh/work.zsh`. fish is installed but not the default.

It installs the Xcode command line tools, Homebrew and chezmoi, then applies
this repo: apps and brews, zsh setup, starship, tmux, lazygit, mise and a git config.
It asks for your git name and work email once.

This repo is public. It holds no secrets and does not use Bitwarden.

## No admin rights

If your user is not an admin, the installer notices and works without sudo
(force it with `WORK_USER_MODE=1`):

- Homebrew goes in `~/homebrew`, and apps go in `~/Applications`.
- `adobe-creative-cloud` needs sudo. It is skipped. Install it
  from the IT self-service app. The list is `adminCasks` in `packages.toml`.
- The Xcode command line tools still need an admin once. The script stops and
  tells you if they are missing.
- Without bottles in a non-default prefix, some brews build from source, so the
  first run is slower.

## Do not run it through `su`

Run the install line as the user who owns the Mac. Under `su adminuser`, `$HOME`
is the admin's home: apps and dotfiles install there, and the admin keychain
keeps asking to be reset. The script refuses to run as the wrong user.

The only admin step is the Xcode command line tools. Run that one with su:

```sh
su adminuser -c 'curl -fsSL https://raw.githubusercontent.com/tpl-digital-experience/work-dotfiles/main/admin-steps.sh | sh'
```

Docker Desktop runs without admin rights. It installs to `~/Applications`.

## Change the app list

Edit `.chezmoidata/packages.toml`, then:

```sh
chezmoi apply
```
