# ---------------------------------------------------------------------------
# Oh My Zsh
# ---------------------------------------------------------------------------
export ZSH="$HOME/.oh-my-zsh"
ZSH_THEME="candy"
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

# Ollama
export OLLAMA_FLASH_ATTENTION=1
export OLLAMA_KV_CACHE_TYPE=q4_0
export OLLAMA_KEEP_ALIVE=30m
export OLLAMA_NUM_PARALLEL=1
export OLLAMA_CONTEXT_LENGTH=8192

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
  source <(fzf --zsh)
fi

# zoxide: `z <part of path>` jumps to a frequently used directory, `zi` picks with fzf
command -v zoxide >/dev/null && eval "$(zoxide init zsh)"

# suggestions from history as you type (accept with →); syntax highlighting must load last
BREW_PREFIX="${HOMEBREW_PREFIX:-/opt/homebrew}"
[[ -r $BREW_PREFIX/share/zsh-autosuggestions/zsh-autosuggestions.zsh ]] &&
  source $BREW_PREFIX/share/zsh-autosuggestions/zsh-autosuggestions.zsh
[[ -r $BREW_PREFIX/share/zsh-syntax-highlighting/zsh-syntax-highlighting.zsh ]] &&
  source $BREW_PREFIX/share/zsh-syntax-highlighting/zsh-syntax-highlighting.zsh
