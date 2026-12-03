# Dotfiles

Personal configuration files for **Omarchy** (and other Linux setups), managed with **GNU Stow**.

## What's Inside

- **`nvim/`** — Neovim config (`lazy.nvim`), set up for Vue/Nuxt, Laravel, and a portable Omarchy theme fallback.
- **`tmux/`** — Tmux configuration (TPM plugins are ignored by Git and installed per machine).
- **`omarchy/`** — Custom Omarchy branding (`screensaver.txt`).
- **`install.sh`** — Backs up any conflicting files to `~/.dotfiles-backup/` and symlinks all packages into `$HOME`.

## Fresh Machine Setup

1. **Install prerequisites** (on Omarchy / Arch):
   ```bash
   sudo pacman -S stow neovim tmux git ripgrep fd
