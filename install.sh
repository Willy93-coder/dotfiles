#!/bin/bash

# dotfiles install script
# Creates symlinks from ~/dotfiles to the expected locations on the system
# Safe to run multiple times - checks if a symlink already exists before creating it.

DOTFILES="$HOME/dotfiles"

# Make sure ~/.config exists (it may not on a fresh system)
mkdir -p "$HOME/.config"

create_symlink() {
  local src=$1
  local dest=$2

  if [ -L "$dest" ]; then
    echo "already exists: $dest"
  elif [ -e "$dest" ]; then
    echo "file exists (not a symlink), skipping: $dest"
  else
    ln -s "$src" "$dest"
    echo "created: $dest -> $src"
  fi
}

# nvim
create_symlink "$DOTFILES/nvim" "$HOME/.config/nvim"

# tmux
create_symlink "$DOTFILES/tmux/.tmux.conf" "$HOME/.tmux.conf"

# zsh
create_symlink "$DOTFILES/zsh/.zshrc" "$HOME/.zshrc"

# ghostty terminal
create_symlink "$DOTFILES/ghostty" "$HOME/.config/ghostty"

echo "done"
