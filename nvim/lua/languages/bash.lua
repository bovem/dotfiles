-- bashls runs shellcheck itself, so no separate linter entry
return {
  treesitter = { "bash" },
  mason = { "bash-language-server", "shellcheck", "shfmt" },
  lsp = { bashls = {} },
  formatters = { sh = { "shfmt" }, bash = { "shfmt" } },
}
