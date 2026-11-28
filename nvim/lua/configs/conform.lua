local languages = require "languages"

local options = {
  -- formatters come from lua/languages/*.lua
  formatters_by_ft = languages.formatters_by_ft,

  -- only languages that set `format_on_save = true` are formatted on save
  format_on_save = function(bufnr)
    if languages.format_on_save[vim.bo[bufnr].filetype] then
      return { timeout_ms = 1000, lsp_format = "fallback" }
    end
  end,
}

return options
