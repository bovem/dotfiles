return {
  treesitter = { "markdown", "markdown_inline" },
  mason = { "marksman", "prettier" },
  lsp = { marksman = {} },
  formatters = { markdown = { "prettier" } },
}
