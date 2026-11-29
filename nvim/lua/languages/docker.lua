return {
  treesitter = { "dockerfile" },
  mason = { "dockerfile-language-server", "hadolint" },
  lsp = { dockerls = {} },
  linters = { dockerfile = { "hadolint" } },
}
