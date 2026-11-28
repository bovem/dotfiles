require("nvchad.configs.lspconfig").defaults()

-- servers come from lua/languages/*.lua
for name, config in pairs(require("languages").lsp) do
  if next(config) then
    vim.lsp.config(name, config)
  end
  vim.lsp.enable(name)
end

-- read :h vim.lsp.config for changing options of lsp servers
