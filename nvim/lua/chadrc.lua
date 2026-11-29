-- Same structure as nvconfig.lua; see all options at
-- https://github.com/NvChad/ui/blob/v3.0/lua/nvconfig.lua

---@type ChadrcConfig
local M = {}

M.base46 = {
  theme = "ayu_dark",
}

M.ui = {
  statusline = {
    theme = "vscode", -- flat, no colored badges
  },
}

return M
