#!/bin/sh
# Check every config in this repo without touching the running setup.
# Runs as the git pre-commit hook (./install.sh links it); run it by hand any time.
set -u

# As the pre-commit hook this runs through the .git/hooks/pre-commit symlink, so
# resolve that first: $0's own directory would be .git/hooks, not scripts/.
script=$0
if [ -L "$script" ]; then
  script="$(dirname "$script")/$(readlink "$script")"
fi
DOTFILES=$(cd "$(dirname "$script")/.." && pwd)
cd "$DOTFILES" || exit 1

# A missing file would make some checks below pass vacuously, so stop here instead
for f in zsh/.zshrc tmux/tmux.conf tmux/plugins.lock starship/starship.toml ghostty/config lazygit/config.yml nvim/init.lua; do
  if [ ! -f "$f" ]; then
    echo "FAIL  $f not found in $DOTFILES"
    exit 1
  fi
done
SCRATCH=$(mktemp -d)
trap 'rm -rf "$SCRATCH"' EXIT
failed=0

pass() { echo "ok    $1"; }
skip() { echo "skip  $1 ($2)"; }
fail() { echo "FAIL  $1"; sed 's/^/      /' "$SCRATCH/out"; failed=1; }
# run NAME CMD...: pass if CMD exits 0 and prints nothing
run() {
  name=$1; shift
  if "$@" >"$SCRATCH/out" 2>&1 && [ ! -s "$SCRATCH/out" ]; then pass "$name"; else fail "$name"; fi
}

# zsh: syntax only
run "zsh syntax" zsh -n zsh/.zshrc

# tmux: load the conf into a throwaway server, minus the lines that start tpm
# (plugins like continuum would otherwise save/restore sessions from that server)
if command -v tmux >/dev/null; then
  awk '/^run .*tpm/ { next } /^if "test ! -d .*tpm"/ { skipnext = 1; next } skipnext { skipnext = 0; next } { print }' \
    tmux/tmux.conf > "$SCRATCH/tmux.conf"
  run "tmux config" sh -c "tmux -L dotfiles-check -f /dev/null start-server \\; source-file '$SCRATCH/tmux.conf' \\; kill-server"
else
  skip "tmux config" "tmux not installed"
fi

# tmux plugins: every @plugin must be pinned in tmux/plugins.lock
sed -n "s/^set -g @plugin '\([^']*\)'.*/\1/p" tmux/tmux.conf | while read -r p; do
  grep -q "^$p [0-9a-f]\{40\}$" tmux/plugins.lock || echo "$p is not in tmux/plugins.lock (run scripts/tmux-plugins.sh lock)"
done > "$SCRATCH/out"
if [ -s "$SCRATCH/out" ]; then fail "tmux plugin lock"; else pass "tmux plugin lock"; fi

# starship: it falls back to defaults on a bad file, so treat any warning as a failure
if command -v starship >/dev/null; then
  run "starship config" sh -c 'STARSHIP_CONFIG=starship/starship.toml STARSHIP_LOG=warn starship print-config >/dev/null'
else
  skip "starship config" "starship not installed"
fi

# ghostty
GHOSTTY=$(command -v ghostty || echo /Applications/Ghostty.app/Contents/MacOS/ghostty)
if [ -x "$GHOSTTY" ]; then
  run "ghostty config" "$GHOSTTY" +validate-config --config-file="$DOTFILES/ghostty/config"
else
  skip "ghostty config" "ghostty not installed"
fi

# lazygit: YAML must parse (lazygit itself only complains when it starts)
if command -v ruby >/dev/null; then
  run "lazygit config" ruby -ryaml -e 'YAML.load_file(ARGV[0]) or abort "empty"' lazygit/config.yml
else
  skip "lazygit config" "ruby not available to parse YAML"
fi

# nvim: start headless and quit; any error message fails the check. Only when the
# live config is this repo, otherwise it would test something else.
if command -v nvim >/dev/null && [ "$(cd ~/.config/nvim 2>/dev/null && pwd -P)" = "$DOTFILES/nvim" ]; then
  run "nvim startup" nvim --headless "+qa"
else
  skip "nvim startup" "~/.config/nvim is not linked to this repo"
fi

# no emoji or Nerd Font icons in the shell, prompt and status bar
perl -CSD -ne 'print "$ARGV:$.: $_" if /[\x{E000}-\x{F8FF}\x{F0000}-\x{10FFFF}\x{1F000}-\x{1FFFF}\x{2600}-\x{26FF}\x{2B00}-\x{2BFF}\x{23E9}-\x{23FF}\x{FE0F}]/; close ARGV if eof' \
  zsh/.zshrc tmux/tmux.conf starship/starship.toml lazygit/config.yml > "$SCRATCH/out"
if [ -s "$SCRATCH/out" ]; then fail "no emoji / icon glyphs"; else pass "no emoji / icon glyphs"; fi

if [ "$failed" -ne 0 ]; then
  echo "checks failed (commit anyway with: git commit --no-verify)"
  exit 1
fi
