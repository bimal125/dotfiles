-- Shell script support: language server, linter and formatter
return {
  { "neovim/nvim-lspconfig", opts = { servers = { bashls = {} } } },
  { "mason-org/mason.nvim", opts = { ensure_installed = { "shellcheck", "shfmt" } } },
}
