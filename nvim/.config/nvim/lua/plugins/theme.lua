-- local omarchy_theme = vim.fn.expand("~/.local/state/omarchy/current/theme/neovim.lua")
--
-- if vim.uv.fs_stat(omarchy_theme) then
--   local ok, spec = pcall(dofile, omarchy_theme)
--   if ok and spec then
--     return spec
--   end
-- end

-- Fallback colorscheme when not using Omarchy or on another machine
-- return {
--   "folke/tokyonight.nvim",
--   lazy = false,
--   priority = 1000,
--   opts = {},
-- }

return {
  {
    "loctvl842/monokai-pro.nvim",
    priority = 1000,
    config = function()
      require("monokai-pro").setup({
        filter = "pro", -- classic, octagon, pro, machine, ristretto, spectrum
      })

      vim.cmd.colorscheme("monokai-pro")
    end,
  },
}
