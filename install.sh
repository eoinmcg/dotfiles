#!/usr/bin/env bash
set -euo pipefail

DOTFILES_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
PACKAGES=("nvim" "tmux" "omarchy")
BACKUP_DIR="$HOME/.dotfiles-backup/$(date +%Y%m%d-%H%M%S)"

if ! command -v stow >/dev/null 2>&1; then
  echo "Error: GNU Stow ('stow') is not installed." >&2
  echo "Install it first (e.g., sudo pacman -S stow)." >&2
  exit 1
fi

backed_up=false

backup_if_needed() {
  local pkg="$1"
  local pkg_dir="$DOTFILES_DIR/$pkg"

  # Walk all files inside the package and check their target path under $HOME
  while IFS= read -r -d '' src; do
    local rel="${src#"$pkg_dir/"}"
    local target="$HOME/$rel"

    # Skip if target doesn't exist or is already a symlink
    if [[ -e "$target" && ! -L "$target" ]]; then
      if [[ "$backed_up" == false ]]; then
        mkdir -p "$BACKUP_DIR"
        backed_up=true
      fi
      mkdir -p "$(dirname "$BACKUP_DIR/$rel")"
      mv "$target" "$BACKUP_DIR/$rel"
      echo "Backed up existing file: $target -> $BACKUP_DIR/$rel"
    fi
  done < <(find "$pkg_dir" -type f -print0)
}

for pkg in "${PACKAGES[@]}"; do
  if [[ ! -d "$DOTFILES_DIR/$pkg" ]]; then
    echo "Skipping '$pkg' (directory not found in $DOTFILES_DIR)"
    continue
  fi

  backup_if_needed "$pkg"
  stow --restow -d "$DOTFILES_DIR" -t "$HOME" "$pkg"
  echo "Stowed: $pkg"
done

if [[ "$backed_up" == true ]]; then
  echo "Backups saved to: $BACKUP_DIR"
fi

echo "Done!"
