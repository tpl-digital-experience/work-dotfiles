# work-dotfiles

chezmoi setup for the work Mac. It installs apps with Homebrew and nothing else.

Microsoft products (Office, Teams, Outlook, OneDrive, Edge, VS Code) are managed
by work. They are not here, and the install script fails if one is added.

## Install

The repo is private, so sign in to GitHub first. On a blank Mac:

```sh
xcode-select --install
```

Finish the dialog. Then install Homebrew from https://brew.sh, and:

```sh
brew install gh && gh auth login --web --git-protocol https
gh repo clone tpl-digital-experience/work-dotfiles ~/work-dotfiles && sh ~/work-dotfiles/bootstrap.sh
```

## Change the app list

Edit `.chezmoidata/packages.toml`, then:

```sh
chezmoi apply
```
