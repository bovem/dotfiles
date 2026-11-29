# Everything these dotfiles expect. Install or update with `brew bundle`;
# `brew bundle check` reports anything missing.

# terminal, shell and editor
brew "tmux"
brew "neovim"
brew "starship"
brew "zsh-autosuggestions"
brew "zsh-syntax-highlighting"

# tools used by the zsh, tmux and nvim configs
brew "fzf"
brew "fd"
brew "ripgrep"
brew "zoxide"
brew "lazygit"

# toolchains Mason needs to install the language servers in nvim/lua/languages/
brew "go"
brew "node"

# Ghostty may already be installed from its .dmg; don't fight that copy
cask "ghostty" unless File.exist?("/Applications/Ghostty.app")
# no font cask: Ghostty ships JetBrains Mono built in
