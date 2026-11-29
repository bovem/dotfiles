# dotfiles

macOS development environment: Ghostty, zsh (Oh My Zsh), tmux and Neovim (NvChad).

| Directory  | Installed to                  |
| ---------- | ----------------------------- |
| `ghostty/` | `~/.config/ghostty/`          |
| `zsh/`     | `~/.zshrc`                    |
| `tmux/`    | `~/.tmux.conf`                |
| `nvim/`    | `~/.config/nvim/`             |

## Setup

```sh
# tools
brew install neovim tmux fzf fd ripgrep zoxide lazygit \
  zsh-autosuggestions zsh-syntax-highlighting
brew install --cask ghostty font-jetbrains-mono
sh -c "$(curl -fsSL https://raw.githubusercontent.com/ohmyzsh/ohmyzsh/master/tools/install.sh)"

# configs
cp zsh/.zshrc ~/.zshrc
cp tmux/tmux.conf ~/.tmux.conf
mkdir -p ~/.config && cp -R ghostty nvim ~/.config/
```

- **tmux**: plugins (tpm, vim-tmux-navigator, resurrect, continuum) install
  themselves on first start; afterwards use `prefix + I` to install, `prefix + U` to update.
  Prefix is `C-Space`.
- **nvim**: lazy.nvim installs plugins on first launch, and Mason installs the
  language servers, formatters and linters listed in `nvim/lua/languages/`.

## Adding a language to nvim

Create `nvim/lua/languages/<name>.lua` (see the field reference at the top of
`nvim/lua/languages/init.lua`) and add `"<name>"` to the `enabled` list there.
