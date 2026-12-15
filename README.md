# work-dotfiles

chezmoi setup for the work Mac. Everything installs in your own home folder.

## Install

Run as the user who owns the Mac. **Do not use `su`**: under `su`, `$HOME` is the
admin's home, so everything installs there and the admin keychain keeps asking to
be reset.

```sh
/bin/sh -c "$(curl -fsSL https://raw.githubusercontent.com/tpl-digital-experience/work-dotfiles/main/bootstrap.sh)"
```

Two steps need admin rights: the Xcode command line tools, and a `/opt/homebrew`
folder owned by you (so Homebrew needs no sudo and uses ready-made downloads).
The script asks for the admin's password, only if they are missing. It runs
`admin-steps.sh` through `su <admin> -c "sudo ..."`. It may ask twice.

Set `ADMIN_USER=name` to skip the "which admin" question.

## What it installs

See `.chezmoidata/packages.toml`. Docker Desktop is not installed with its cask
(that needs admin rights). The script copies `Docker.app` into `~/Applications`.

- **required**: Docker (CLI + Desktop), Claude (app + Claude Code), VS Code,
  node, php, composer, pnpm, yarn. If one fails, the run fails.
- **optional**: terminal tools (starship, atuin, fzf, delta, neovim, ...), Ghostty,
  Dia, Herd, Postman, Sketch, JetBrains Toolbox, Bitwarden, Raycast and more. A
  failure here only prints a warning.
- **Tailscale**: a system package, so `bootstrap.sh` asks for the admin password.
  Approve its network extension on first launch.
- **manual**: Adobe Creative Cloud needs admin. Install it from the IT self-service app.

Microsoft products (Office, Teams, Outlook, OneDrive, Edge) are managed by work.
The install script fails if one is added to the list.

Your login shell stays zsh. `~/.zshrc` gets a three-line block at the end that
loads `~/.config/zsh/work.zsh` (starship, zoxide, atuin, fzf, aliases).

## Terminal look

Apple Terminal gets a `Work` profile (copied from the personal Mac: Clear Dark,
JetBrainsMono Nerd Font) and it becomes the default. The prompt is plain
starship. If Terminal does not pick it up, double-click
`~/.config/terminal/Work.terminal`, then set it as Default in Terminal settings.

## Change the list

Edit `.chezmoidata/packages.toml`, then:

```sh
chezmoi apply
```
