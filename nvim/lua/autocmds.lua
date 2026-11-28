require "nvchad.autocmds"

-- nvim-treesitter's main branch doesn't enable highlighting by itself:
-- start it for any filetype whose parser is installed
vim.api.nvim_create_autocmd("FileType", {
  group = vim.api.nvim_create_augroup("treesitter-highlight", { clear = true }),
  callback = function(args)
    pcall(vim.treesitter.start, args.buf)
  end,
})
