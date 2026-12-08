return {
  {
    "mason-org/mason.nvim",
    cmd = "Mason",
    opts = {},
  },
  {
    "mason-org/mason-lspconfig.nvim",
    event = "VeryLazy",
    dependencies = {
      "mason-org/mason.nvim",
      "neovim/nvim-lspconfig",
    },
    opts = {
      ensure_installed = {
        "gopls",
        "herb_ls",
        "jsonls",
        "lua_ls",
        "roslyn_ls",
        "ruby_lsp",
        "ts_ls",
      },
      automatic_enable = true,
    },
  },
}
