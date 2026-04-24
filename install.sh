#!/usr/bin/env bash
set -euo pipefail

DOTFILES_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
BACKUP_DIR="$HOME/.local/state/dotfiles/backup-$(date +%Y%m%d-%H%M%S)"

backup_path() {
  local path="$1"
  if [ -e "$path" ] || [ -L "$path" ]; then
    mkdir -p "$BACKUP_DIR$(dirname "${path#$HOME}")"
    mv "$path" "$BACKUP_DIR${path#$HOME}"
    echo "backup: $path -> $BACKUP_DIR${path#$HOME}"
  fi
}

link_path() {
  local source="$1"
  local target="$2"
  mkdir -p "$(dirname "$target")"
  if [ -L "$target" ] && [ "$(readlink "$target")" = "$source" ]; then
    echo "exists: $target -> $source"
    return
  fi
  backup_path "$target"
  ln -s "$source" "$target"
  echo "link: $target -> $source"
}

link_path "$DOTFILES_DIR/.config/vim" "$HOME/.config/vim"
link_path "$DOTFILES_DIR/.config/nvim" "$HOME/.config/nvim"
link_path "$DOTFILES_DIR/.config/tmux" "$HOME/.config/tmux"

link_path "$HOME/.config/vim" "$HOME/.vim"
link_path "$HOME/.config/vim/vimrc" "$HOME/.vimrc"
link_path "$HOME/.config/tmux/tmux.conf" "$HOME/.tmux.conf"

cat <<MSG

Done.
Backups, if any, are in: $BACKUP_DIR

For tmux plugins, start tmux and press prefix + I after TPM is installed.
MSG
