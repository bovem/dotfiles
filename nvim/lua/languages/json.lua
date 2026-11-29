return {
  treesitter = { "json" },
  mason = { "json-lsp", "prettier" },
  lsp = {
    jsonls = {
      settings = { json = { validate = { enable = true } } },
      -- schemas from SchemaStore.nvim (package.json, tsconfig.json, ...); added
      -- in place because the client keeps a reference to this settings table
      before_init = function(_, config)
        config.settings.json.schemas = require("schemastore").json.schemas()
      end,
    },
  },
  formatters = { json = { "prettier" }, jsonc = { "prettier" } },
}
