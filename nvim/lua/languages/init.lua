-- Language registry.
--
-- Each language lives in its own file under lua/languages/ and returns a table
-- with any of these (all optional) fields:
--
--   treesitter     = { "go", "gomod" },                 -- parsers to install
--   mason          = { "gopls", "gofumpt" },            -- Mason package names to install
--   lsp            = { gopls = { settings = {...} } },  -- server name -> vim.lsp.config table
--   formatters     = { go = { "goimports" } },          -- filetype -> conform formatters
--   format_on_save = true,                              -- format this language's filetypes on save
--   linters        = { go = { "golangcilint" } },       -- filetype -> nvim-lint linters
--
-- To add a language: create lua/languages/<name>.lua and add "<name>" below.

local enabled = { "lua", "web", "go", "json", "yaml", "bash", "markdown", "docker" }

local M = {
  treesitter = {},
  mason = {},
  lsp = {},
  formatters_by_ft = {},
  format_on_save = {},
  linters_by_ft = {},
}

local seen_mason = {}

for _, name in ipairs(enabled) do
  local lang = require("languages." .. name)

  vim.list_extend(M.treesitter, lang.treesitter or {})

  for _, pkg in ipairs(lang.mason or {}) do
    if not seen_mason[pkg] then
      seen_mason[pkg] = true
      table.insert(M.mason, pkg)
    end
  end

  for server, config in pairs(lang.lsp or {}) do
    M.lsp[server] = config
  end

  for ft, formatters in pairs(lang.formatters or {}) do
    M.formatters_by_ft[ft] = formatters
    if lang.format_on_save then
      M.format_on_save[ft] = true
    end
  end

  for ft, linters in pairs(lang.linters or {}) do
    M.linters_by_ft[ft] = linters
  end
end

return M
