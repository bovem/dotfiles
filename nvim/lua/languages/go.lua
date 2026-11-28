return {
  treesitter = { "go", "gomod", "gosum", "gowork" },

  mason = { "gopls", "goimports", "gofumpt", "golangci-lint" },

  lsp = {
    gopls = {
      settings = {
        gopls = {
          gofumpt = true, -- match the gofumpt formatter below
          usePlaceholders = true, -- fill in function arguments on completion
          completeUnimported = true, -- suggest packages that aren't imported yet
          analyses = {
            unusedparams = true,
            unusedwrite = true,
            nilness = true,
            useany = true,
          },
          -- staticcheck is left off because golangci-lint already runs it
        },
      },
    },
  },

  -- goimports fixes imports, then gofumpt applies stricter gofmt formatting
  formatters = { go = { "goimports", "gofumpt" } },
  format_on_save = true,

  linters = { go = { "golangcilint" } },
}
