#!/bin/sh
# Keep tmux plugins at the commits in tmux/plugins.lock (like nvim's lazy-lock.json).
#
#   scripts/tmux-plugins.sh restore   install missing plugins, reset all to the locked commits
#   scripts/tmux-plugins.sh lock      record the commits currently installed
#
# Plugins stay on their branch (reset, not checkout), so prefix + U still updates them.
set -eu

DOTFILES=$(cd "$(dirname "$0")/.." && pwd)
LOCK="$DOTFILES/tmux/plugins.lock"
PLUGINS="$HOME/.tmux/plugins"

restore() {
  mkdir -p "$PLUGINS"
  grep -v '^#' "$LOCK" | while read -r name commit; do
    [ -n "$name" ] || continue
    dir="$PLUGINS/${name##*/}"
    if [ ! -d "$dir/.git" ]; then
      git clone -q "https://github.com/$name" "$dir"
    fi
    if ! git -C "$dir" cat-file -e "$commit^{commit}" 2>/dev/null; then
      git -C "$dir" fetch -q origin
    fi
    if [ "$(git -C "$dir" rev-parse HEAD)" = "$commit" ]; then
      echo "ok      $name"
    else
      git -C "$dir" reset -q --hard "$commit"
      echo "pinned  $name -> ${commit%"${commit#???????}"}"
    fi
  done
}

lock() {
  {
    sed -n '/^#/p' "$LOCK"
    sed -n "s/^set -g @plugin '\([^']*\)'.*/\1/p" "$DOTFILES/tmux/tmux.conf" | while read -r name; do
      echo "$name $(git -C "$PLUGINS/${name##*/}" rev-parse HEAD)"
    done
  } > "$LOCK.tmp"
  mv "$LOCK.tmp" "$LOCK"
  echo "wrote $LOCK"
}

case "${1:-}" in
  restore) restore ;;
  lock) lock ;;
  *) echo "usage: $0 restore|lock" >&2; exit 2 ;;
esac
