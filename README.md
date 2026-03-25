# dotfiles

Personal dotfiles for macOS, managed with symlinks.

## What's included

| Directory | Contents |
|-----------|----------|
| `zsh/`    | `.zshrc`, `.zshenv`, `.zprofile`, `.p10k.zsh` |
| `git/`    | `.gitconfig`, global `ignore` |
| `gh/`     | GitHub CLI `config.yml` |
| `Brewfile`| Homebrew taps, formulae, casks, and VS Code extensions |

## Setup on a new machine

```bash
git clone https://github.com/Roberdvs/dotfiles.git ~/Repositories/dotfiles
cd ~/Repositories/dotfiles
chmod +x install.sh
./install.sh
```

## How it works

`install.sh` will:

1. Install Homebrew (if missing)
2. Install all packages from the `Brewfile`
3. Install Oh My Zsh and plugins (if missing)
4. Symlink all config files to their expected locations
5. Back up any existing files to `*.bak`

## Updating

Edit files in this repo, then commit and push. Changes take effect immediately since configs are symlinked.

To update the Brewfile after installing new packages:

```bash
brew bundle dump --file=~/Repositories/dotfiles/Brewfile --force
```
