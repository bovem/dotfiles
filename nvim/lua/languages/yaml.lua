return {
  treesitter = { "yaml" },
  mason = { "yaml-language-server", "prettier" },
  lsp = {
    yamlls = {
      settings = {
        yaml = { schemaStore = { enable = false, url = "" } }, -- use SchemaStore.nvim's copy instead
      },
      -- schemas from SchemaStore.nvim (GitHub Actions, docker-compose, k8s, ...); added
      -- in place because the client keeps a reference to this settings table
      before_init = function(_, config)
        config.settings.yaml.schemas = require("schemastore").yaml.schemas()
      end,
    },
  },
  formatters = { yaml = { "prettier" } },
}
