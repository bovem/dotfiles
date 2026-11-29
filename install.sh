#!/bin/sh
# Link these dotfiles into place, so the repo *is* the live config: edits apply
# immediately and can't drift from what's committed.
#
# Safe to re-run. Correct links are left alone; anything else in the way is moved
# to ~/.dotfiles-backup/<timestamp>/ (same path under it), never deleted.
# Install the tools first with `brew bundle`.
set -eu

DOTFILES=$(cd "$(dirname "$0")" && pwd)
BACKUP="$HOME/.dotfiles-backup/$(date +%Y%m%d-%H%M%S)"

backup() {
  dest=$1
  saved="$BACKUP${dest#"$HOME"}"
  mkdir -p "$(dirname "$saved")"
  mv "$dest" "$saved"
  echo "backup  $dest -> $saved"
}

# link SOURCE (relative to the repo) DEST
link() {
  src="$DOTFILES/$1"
  dest=$2
  if [ -L "$dest" ] && [ "$(readlink "$dest")" = "$src" ]; then
    echo "ok      $dest"
    return
  fi
  if [ -e "$dest" ] || [ -L "$dest" ]; then
    backup "$dest"
  fi
  mkdir -p "$(dirname "$dest")"
  ln -s "$src" "$dest"
  echo "linked  $dest -> $src"
}

LAZYGIT_DIR=$(lazygit --print-config-dir 2>/dev/null || echo "$HOME/Library/Application Support/lazygit")

link zsh/.zshrc             "$HOME/.zshrc"
link tmux/tmux.conf         "$HOME/.tmux.conf"
link starship/starship.toml "$HOME/.config/starship.toml"
link ghostty                "$HOME/.config/ghostty"
link nvim                   "$HOME/.config/nvim"
link lazygit/config.yml     "$LAZYGIT_DIR/config.yml"

# Ghostty on macOS also reads this file, *after* ~/.config/ghostty/config, so anything
# in it (it once held `theme = Flexoki Dark`) silently overrides the repo.
GHOSTTY_MACOS="$HOME/Library/Application Support/com.mitchellh.ghostty/config"
if [ -e "$GHOSTTY_MACOS" ]; then
  backup "$GHOSTTY_MACOS"
fi

# tmux plugins at the commits in tmux/plugins.lock
"$DOTFILES/scripts/tmux-plugins.sh" restore

# check configs before every commit
if [ -d "$DOTFILES/.git" ]; then
  ln -sf ../../scripts/check.sh "$DOTFILES/.git/hooks/pre-commit"
  echo "hook    .git/hooks/pre-commit -> scripts/check.sh"
fi

if [ -d "$BACKUP" ]; then
  echo "Replaced files are in $BACKUP"
fi
echo "Done. Reload tmux (prefix + r) and Ghostty (Cmd+Shift+,), and open a new shell."
