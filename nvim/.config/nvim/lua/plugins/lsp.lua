return {
  {
    "neovim/nvim-lspconfig",
    opts = {
      servers = {
        -- Vue/TS/JS (vtsls + vue_ls), PHP (intelephense), and Python (pyright + ruff)
        -- are configured by LazyVim extras in lazyvim.json.
        -- Keep ts_ls disabled so mason-lspconfig won't auto-enable it alongside vtsls.
        ts_ls = { enabled = false },
        tailwindcss = {},
        gopls = {},
      },
    },
  },
}
