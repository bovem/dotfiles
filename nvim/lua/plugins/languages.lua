-- Plugins that wire up lua/languages/*.lua. You shouldn't need to edit this
-- file to add a language; add a file under lua/languages/ instead.
return {
  -- install the Mason packages every language asks for
  {
    "WhoIsSethDaniel/mason-tool-installer.nvim",
    dependencies = { "mason-org/mason.nvim" },
    event = "VeryLazy",
    opts = function()
      return { ensure_installed = require("languages").mason, run_on_start = true }
    end,
  },

  -- linting
  {
    "mfussenegger/nvim-lint",
    event = { "BufReadPost", "BufNewFile" },
    config = function()
      local lint = require "lint"
      lint.linters_by_ft = require("languages").linters_by_ft

      local function try_lint()
        -- skip linters that aren't installed yet instead of erroring
        local names = vim.tbl_filter(function(name)
          local linter = lint.linters[name]
          if type(linter) == "function" then
            linter = linter()
          end
          local cmd = linter and linter.cmd
          if type(cmd) == "function" then
            cmd = cmd()
          end
          return type(cmd) == "string" and vim.fn.executable(cmd) == 1
        end, lint.linters_by_ft[vim.bo.filetype] or {})
        if #names > 0 then
          lint.try_lint(names)
        end
      end

      vim.api.nvim_create_autocmd({ "BufReadPost", "BufWritePost" }, {
        group = vim.api.nvim_create_augroup("languages-lint", { clear = true }),
        callback = try_lint,
      })
      try_lint() -- the buffer that triggered loading this plugin
    end,
  },

  -- nvim-treesitter's main branch ignores `ensure_installed`, so install explicitly
  {
    "nvim-treesitter/nvim-treesitter",
    -- NvChad's build step also runs :TSInstallAll, which the main branch removed
    build = ":TSUpdate",
    config = function(_, opts)
      local ts = require "nvim-treesitter"
      ts.setup(opts)
      local parsers = vim.list_extend(vim.deepcopy(opts.ensure_installed or {}), require("languages").treesitter)
      ts.install(parsers)
    end,
  },
}
