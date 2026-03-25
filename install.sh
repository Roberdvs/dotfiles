#!/usr/bin/env bash
set -euo pipefail

DOTFILES_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"

info() { printf "\033[1;34m[info]\033[0m %s\n" "$1"; }
warn() { printf "\033[1;33m[warn]\033[0m %s\n" "$1"; }
ok()   { printf "\033[1;32m[ ok ]\033[0m %s\n" "$1"; }

link_file() {
    local src="$1" dst="$2"
    if [ -L "$dst" ]; then
        rm "$dst"
    elif [ -f "$dst" ] || [ -d "$dst" ]; then
        warn "Backing up existing $dst to ${dst}.bak"
        mv "$dst" "${dst}.bak"
    fi
    mkdir -p "$(dirname "$dst")"
    ln -s "$src" "$dst"
    ok "Linked $dst -> $src"
}

# --- Homebrew ---
if ! command -v brew &>/dev/null; then
    info "Installing Homebrew..."
    /bin/bash -c "$(curl -fsSL https://raw.githubusercontent.com/Homebrew/install/HEAD/install.sh)"
    eval "$(/opt/homebrew/bin/brew shellenv)"
fi

info "Installing Homebrew packages..."
brew bundle --file="$DOTFILES_DIR/Brewfile" --no-lock

# --- Oh My Zsh ---
if [ ! -d "$HOME/.oh-my-zsh" ]; then
    info "Installing Oh My Zsh..."
    sh -c "$(curl -fsSL https://raw.githubusercontent.com/ohmyzsh/ohmyzsh/master/tools/install.sh)" "" --unattended
fi

# --- zsh-syntax-highlighting plugin ---
ZSH_CUSTOM="${ZSH_CUSTOM:-$HOME/.oh-my-zsh/custom}"
if [ ! -d "$ZSH_CUSTOM/plugins/zsh-syntax-highlighting" ]; then
    info "Installing zsh-syntax-highlighting..."
    git clone https://github.com/zsh-users/zsh-syntax-highlighting.git "$ZSH_CUSTOM/plugins/zsh-syntax-highlighting"
fi

# --- Symlinks ---
info "Creating symlinks..."

# Zsh
link_file "$DOTFILES_DIR/zsh/.zshrc"     "$HOME/.zshrc"
link_file "$DOTFILES_DIR/zsh/.zshenv"    "$HOME/.zshenv"
link_file "$DOTFILES_DIR/zsh/.zprofile"  "$HOME/.zprofile"
link_file "$DOTFILES_DIR/zsh/.p10k.zsh"  "$HOME/.p10k.zsh"

# Git
link_file "$DOTFILES_DIR/git/.gitconfig" "$HOME/.gitconfig"
mkdir -p "$HOME/.config/git"
link_file "$DOTFILES_DIR/git/ignore"     "$HOME/.config/git/ignore"

# GitHub CLI
mkdir -p "$HOME/.config/gh"
link_file "$DOTFILES_DIR/gh/config.yml"  "$HOME/.config/gh/config.yml"

echo ""
ok "Dotfiles installed! Restart your terminal or run: exec zsh"
