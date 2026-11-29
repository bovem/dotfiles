# dotfiles

macOS development environment: Ghostty, zsh, tmux, Neovim (NvChad), Starship and
lazygit, all in Ayu dark, with no emoji or icon fonts outside nvim.

| Directory  | Linked to                                         |
| ---------- | ------------------------------------------------- |
| `ghostty/` | `~/.config/ghostty/`                              |
| `zsh/`     | `~/.zshrc`                                        |
| `tmux/`    | `~/.tmux.conf`                                    |
| `nvim/`    | `~/.config/nvim/`                                 |
| `starship/`| `~/.config/starship.toml`                         |
| `lazygit/` | `~/Library/Application Support/lazygit/config.yml`|

## Setup

```sh
brew bundle      # tools from the Brewfile
./install.sh     # symlink the configs, pin tmux plugins, add the pre-commit check
```

`install.sh` is safe to re-run. It symlinks each config, so editing a file here
changes the live setup immediately. Anything already in the way is moved to
`~/.dotfiles-backup/<timestamp>/`, never deleted. It also moves aside Ghostty's
macOS config (`~/Library/Application Support/com.mitchellh.ghostty/config`), which
loads after `~/.config/ghostty/config` and would override it.

## Keeping it working

- `scripts/check.sh` validates every config (zsh syntax, tmux, Starship, Ghostty,
  lazygit, nvim startup) and fails if an emoji or icon glyph slips into the shell,
  prompt or status bar. It runs before every commit; skip it with `git commit --no-verify`.
- **tmux plugins** are pinned in `tmux/plugins.lock`. After updating them with
  `prefix + U`, run `scripts/tmux-plugins.sh lock` and commit;
  `scripts/tmux-plugins.sh restore` goes back to the pinned commits.
- **nvim plugins** are pinned in `nvim/lazy-lock.json`. Commit it after `:Lazy update`;
  `:Lazy restore` goes back.
- **Tools**: `brew bundle check` reports anything in the Brewfile that's missing.

## Notes

- **tmux**: prefix is `C-Space`; `prefix + g` opens lazygit in a popup.
- **nvim**: lazy.nvim installs plugins on first launch, and Mason installs the
  language servers, formatters and linters listed in `nvim/lua/languages/`.
- **zsh**: plain zsh, no framework. History, completion and key settings are spelled
  out at the top of `zsh/.zshrc`.

## Adding a language to nvim

Create `nvim/lua/languages/<name>.lua` (see the field reference at the top of
`nvim/lua/languages/init.lua`) and add `"<name>"` to the `enabled` list there.
