# ---------------------------------------------------------------------------
# Environment
# ---------------------------------------------------------------------------
export EDITOR="nvim"
export VISUAL="nvim"
export PAGER="less"
export LESS="-R"

# colours for ls (BSD) and completion lists
export CLICOLOR=1
export LSCOLORS="Gxfxcxdxbxegedabagacad"
export LS_COLORS="di=1;36:ln=35:so=32:pi=33:ex=31:bd=34;46:cd=34;43:su=30;41:sg=30;46:tw=30;42:ow=30;43"

export PATH="$HOME/.local/bin:$PATH"   # Hermes Agent and other user tools
export PATH="$PATH:/Applications/Docker.app/Contents/Resources/bin"

# ---------------------------------------------------------------------------
# History
# ---------------------------------------------------------------------------
HISTFILE=~/.zsh_history
HISTSIZE=50000
SAVEHIST=10000
setopt extended_history       # save timestamps
setopt share_history          # share history between open shells
setopt hist_expire_dups_first hist_ignore_dups
setopt hist_ignore_space      # a leading space keeps a command out of history
setopt hist_verify            # !! and friends expand for review instead of running

# ---------------------------------------------------------------------------
# Shell behaviour
# ---------------------------------------------------------------------------
setopt auto_cd                # type a directory name to cd into it
setopt auto_pushd pushd_ignore_dups pushdminus   # cd keeps a stack: cd -<Tab>
setopt interactive_comments long_list_jobs no_flow_control combining_chars

# ---------------------------------------------------------------------------
# Completion
# ---------------------------------------------------------------------------
# Docker CLI completions (fpath must be set before compinit)
fpath=($HOME/.docker/completions $fpath)

ZSH_CACHE="${XDG_CACHE_HOME:-$HOME/.cache}/zsh"
mkdir -p "$ZSH_CACHE"
zmodload zsh/complist
autoload -Uz compinit && compinit -d "$ZSH_CACHE/zcompdump"
setopt complete_in_word always_to_end

zstyle ':completion:*' menu select                       # arrow through matches
zstyle ':completion:*' matcher-list 'm:{[:lower:][:upper:]}={[:upper:][:lower:]}' 'r:|=*' 'l:|=* r:|=*'
zstyle ':completion:*' special-dirs true
zstyle ':completion:*' list-colors "${(s.:.)LS_COLORS}"
zstyle ':completion:*' use-cache yes
zstyle ':completion:*' cache-path "$ZSH_CACHE"
zstyle ':completion:*:cd:*' tag-order local-directories directory-stack path-directories
zstyle ':completion:*:*:*:*:processes' command "ps -u $USER -o pid,user,comm -w -w"
zstyle ':completion:*:*:kill:*:processes' list-colors '=(#b) #([0-9]#) ([0-9a-z-]#)*=01;34=0=01'
# hide system accounts when completing user names (e.g. ssh user@)
zstyle ':completion:*:*:*:users' ignored-patterns '_*' daemon nobody root
zstyle '*' single-ignored show

# ---------------------------------------------------------------------------
# Key bindings
# ---------------------------------------------------------------------------
# emacs keys: zsh would pick vi mode on its own because EDITOR is nvim
bindkey -e

# up/down search history for lines starting with what's already typed
autoload -Uz up-line-or-beginning-search down-line-or-beginning-search edit-command-line
zle -N up-line-or-beginning-search
zle -N down-line-or-beginning-search
zle -N edit-command-line
bindkey '^[[A' up-line-or-beginning-search   '^[OA' up-line-or-beginning-search
bindkey '^[[B' down-line-or-beginning-search '^[OB' down-line-or-beginning-search

bindkey '^[[H' beginning-of-line '^[OH' beginning-of-line '^[[1~' beginning-of-line   # Home
bindkey '^[[F' end-of-line       '^[OF' end-of-line       '^[[4~' end-of-line         # End
bindkey '^[[5~' up-line-or-history '^[[6~' down-line-or-history                    # PageUp/Down
bindkey '^[[3~' delete-char '^[[3;5~' kill-word                                   # (Ctrl-)Delete
bindkey '^[[1;5C' forward-word   '^[[1;5D' backward-word                          # Ctrl + arrows
bindkey '^[w' kill-region                                   # Alt-w cuts the selection
bindkey '^[m' copy-prev-shell-word                          # Alt-m repeats the last word
bindkey -s '^[l' '^Q ls^J'                                  # Alt-l runs ls
bindkey '^[[Z' reverse-menu-complete                        # Shift-Tab
bindkey '^X^E' edit-command-line                            # edit the line in nvim
bindkey ' ' magic-space                                     # expand !! on space

# quote ? & * in pasted URLs automatically
autoload -Uz bracketed-paste-magic url-quote-magic
zle -N bracketed-paste bracketed-paste-magic
zle -N self-insert url-quote-magic

# ---------------------------------------------------------------------------
# Aliases
# ---------------------------------------------------------------------------
alias ls='ls -G'
alias l='ls -lah'
alias ll='ls -lh'
alias la='ls -lAh'
alias grep='grep --color=auto --exclude-dir={.bzr,CVS,.git,.hg,.svn,.idea,.tox,.venv,venv}'
alias history='fc -l 1'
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

# starship prompt, config in ~/.config/starship.toml; a plain fallback without it
if command -v starship >/dev/null; then
  eval "$(starship init zsh)"
  # blank line between prompts, but not above the first one (keeps the shell
  # tight under the tmux bar) or right after `clear`
  autoload -Uz add-zsh-hook
  _prompt_gap() { [[ -n $_prompt_gap_on ]] && print; _prompt_gap_on=1 }
  _prompt_gap_reset() { [[ $1 == clear || $1 == reset ]] && unset _prompt_gap_on }
  add-zsh-hook precmd _prompt_gap
  add-zsh-hook preexec _prompt_gap_reset
else
  autoload -Uz vcs_info add-zsh-hook
  add-zsh-hook precmd vcs_info
  zstyle ':vcs_info:git:*' formats ' git:%b'
  setopt prompt_subst
  PROMPT='%F{blue}%~%f%F{yellow}${vcs_info_msg_0_}%f %(?.%F{green}.%F{red})❯%f '
fi

# suggestions from history as you type (accept with →); syntax highlighting must load last
BREW_PREFIX="${HOMEBREW_PREFIX:-/opt/homebrew}"
[[ -r $BREW_PREFIX/share/zsh-autosuggestions/zsh-autosuggestions.zsh ]] &&
  source $BREW_PREFIX/share/zsh-autosuggestions/zsh-autosuggestions.zsh
[[ -r $BREW_PREFIX/share/zsh-syntax-highlighting/zsh-syntax-highlighting.zsh ]] &&
  source $BREW_PREFIX/share/zsh-syntax-highlighting/zsh-syntax-highlighting.zsh
