# work-dotfiles

chezmoi setup for the work Mac. It installs apps with Homebrew and nothing else.

Microsoft products (Office, Teams, Outlook, OneDrive, Edge, VS Code) are managed
by work. They are not here, and the install script fails if one is added.

## Install

On the work Mac, one line. It needs nothing installed first:

```sh
/bin/sh -c "$(curl -fsSL https://raw.githubusercontent.com/tpl-digital-experience/work-dotfiles/main/bootstrap.sh)"
```

It installs the Xcode command line tools, Homebrew and chezmoi, then applies
this repo: apps and brews, fish, starship, tmux, lazygit, mise and a git config.
It asks for your git name and work email once.

This repo is public. It holds no secrets and does not use Bitwarden.

## Change the app list

Edit `.chezmoidata/packages.toml`, then:

```sh
chezmoi apply
```
