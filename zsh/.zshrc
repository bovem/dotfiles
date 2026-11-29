# ---------------------------------------------------------------------------
# Oh My Zsh
# ---------------------------------------------------------------------------
export ZSH="$HOME/.oh-my-zsh"
# prompt comes from starship (see Tools below); fall back to candy without it
command -v starship >/dev/null && ZSH_THEME="" || ZSH_THEME="candy"
plugins=(git)

# The following lines have been added by Docker Desktop to enable Docker CLI completions.
# (fpath must be set before Oh My Zsh, which runs compinit itself)
fpath=($HOME/.docker/completions $fpath)
# End of Docker CLI completions

source $ZSH/oh-my-zsh.sh

# ---------------------------------------------------------------------------
# Environment
# ---------------------------------------------------------------------------
export EDITOR="nvim"
export VISUAL="nvim"

export PATH="$HOME/.local/bin:$PATH"   # Hermes Agent and other user tools
export PATH="$PATH:/Applications/Docker.app/Contents/Resources/bin"

# ---------------------------------------------------------------------------
# Aliases
# ---------------------------------------------------------------------------
alias tdev='cd ~/Developer && tmux new-session -A -s dev'
alias notes='cd "$HOME/Library/Mobile Documents/iCloud~md~obsidian/Documents/KnowledgeBase"'

# ---------------------------------------------------------------------------
# Tools (brew install fzf zoxide zsh-autosuggestions zsh-syntax-highlighting)
# ---------------------------------------------------------------------------
# fzf: Ctrl-R fuzzy history, Ctrl-T fuzzy file picker, Alt-C fuzzy cd, **<Tab> completion
if command -v fzf >/dev/null; then
  export FZF_DEFAULT_COMMAND="fd --type f --hidden --exclude .git"
  export FZF_CTRL_T_COMMAND="$FZF_DEFAULT_COMMAND"
  export FZF_ALT_C_COMMAND="fd --type d --hidden --exclude .git"
  # Ayu dark colours (fzf otherwise uses its own 256-colour palette)
  export FZF_DEFAULT_OPTS="--color=fg:#bfbdb6,bg:-1,hl:#e6b450,fg+:#bfbdb6,bg+:#1e232b,hl+:#ffb454 \
--color=info:#686868,prompt:#ff8f40,pointer:#ff8f40,marker:#aad94c,spinner:#ff8f40,header:#59c2ff,border:#1e232b"
  source <(fzf --zsh)
fi

# zoxide: `z <part of path>` jumps to a frequently used directory, `zi` picks with fzf
command -v zoxide >/dev/null && eval "$(zoxide init zsh)"

# starship prompt, config in ~/.config/starship.toml
command -v starship >/dev/null && eval "$(starship init zsh)"

# suggestions from history as you type (accept with →); syntax highlighting must load last
BREW_PREFIX="${HOMEBREW_PREFIX:-/opt/homebrew}"
[[ -r $BREW_PREFIX/share/zsh-autosuggestions/zsh-autosuggestions.zsh ]] &&
  source $BREW_PREFIX/share/zsh-autosuggestions/zsh-autosuggestions.zsh
[[ -r $BREW_PREFIX/share/zsh-syntax-highlighting/zsh-syntax-highlighting.zsh ]] &&
  source $BREW_PREFIX/share/zsh-syntax-highlighting/zsh-syntax-highlighting.zsh
