return {
  {
    "mason-org/mason.nvim",
    opts = {},
  },
  {
    "mason-org/mason-lspconfig.nvim",
    dependencies = {
      "mason-org/mason.nvim",
      "neovim/nvim-lspconfig",
    },
    opts = {
      ensure_installed = {
        "ts_ls",
        "vue_ls",
        "intelephense",
        "tailwindcss",
        "pyright",
        "ruff",
        "gopls",
      },
    },
    config = function(_, opts)
      require("mason-lspconfig").setup(opts)

      local vue_ls_path = vim.fn.stdpath("data")
        .. "/mason/packages/vue-language-server/node_modules/@vue/language-server"

      vim.lsp.config("ts_ls", {
        filetypes = { "typescript", "javascript", "javascriptreact", "typescriptreact", "vue" },
        init_options = {
          plugins = {
            {
              name = "@vue/typescript-plugin",
              location = vue_ls_path,
              languages = { "vue" },
            },
          },
        },
      })

      vim.lsp.config("vue_ls", {})
      vim.lsp.config("intelephense", {})
      vim.lsp.config("tailwindcss", {})
      vim.lsp.config("pyright", {})
      vim.lsp.config("ruff", {})
      vim.lsp.config("gopls", {})

      vim.lsp.enable({ "ts_ls", "vue_ls", "intelephense", "tailwindcss", "pyright", "ruff", "gopls", })
    end,
  },
}
