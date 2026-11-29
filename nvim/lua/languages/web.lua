return {
  treesitter = { "html", "css" },
  mason = { "html-lsp", "css-lsp", "prettier" },
  lsp = {
    html = {},
    cssls = {},
  },
  formatters = {
    html = { "prettier" },
    css = { "prettier" },
    scss = { "prettier" },
  },
}
