# Dotfiles

Personal setup for macOS and Debian/Ubuntu. Two profiles: `base` and `personal`. Extras for one machine go in untracked local files.

## What install does

- Installs packages (Homebrew on macOS, apt on Linux).
- Adds config to your home files inside a marked block. It never deletes your own lines.
- Makes a backup of each existing file in `~/.dotfiles-backup` before the first change.
- Is safe to run again. Each run replaces only the marked block.

## New machine, macOS

1. Install the command line tools: `xcode-select --install`
2. Install Homebrew: see https://brew.sh
3. Clone the repo: `git clone <repo> ~/code/dotfiles && cd ~/code/dotfiles`
4. Install oh-my-zsh: see https://ohmyz.sh
5. Run `./install.sh --profile personal` (or `--profile base` for the shared packages only).
6. In iTerm2, select the "FiraCode Nerd Font" font.
7. Open vim and run `:PlugInstall`.
8. Personal only: sign in to the Mac App Store, then run `./install.sh --profile personal` again. `mas` needs a login.
9. Install language versions with mise, for example `mise use -g ruby node`.

## New machine, Linux

1. `git clone <repo> ~/code/dotfiles && cd ~/code/dotfiles`
2. `./install.sh --profile personal`
3. Open vim and run `:PlugInstall`.

## Git identity

This repo commits with `ls1986br@gmail.com`. Set it in the repo only:

```sh
git config --local user.name "Luciano Sousa"
git config --local user.email "ls1986br@gmail.com"
```

The install does not set your global git name or email. Keep your global email for your other repos.

## Files

| Path | Purpose |
|---|---|
| `install.sh` | Entry point. Detects the OS. |
| `scripts/` | macOS and Linux steps, shared helpers |
| `brew/Brewfile.base` | Packages for every machine |
| `brew/Brewfile.personal` | Personal extras only |
| `files/` | Config snippets that go into `~` |
| `~/Brewfile.local`, `~/.zshrc.local` | Optional and untracked. Extras for one machine. Loaded when present. |

To change a package list, edit one Brewfile. A package goes in `base` or in one profile, never in both.
