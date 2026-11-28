-- lua_ls is configured and enabled by NvChad itself, so no lsp entry here.
return {
  treesitter = { "lua", "luadoc" },
  mason = { "lua-language-server", "stylua" },
  formatters = { lua = { "stylua" } },
}
