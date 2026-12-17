return {
  { "LazyVim/LazyVim", opts = { colorscheme = "tokyonight-night" } },
  {
    "folke/tokyonight.nvim",
    opts = {
      transparent = true,
      styles = { sidebars = "transparent", floats = "transparent" },
    },
  },
  {
    "folke/snacks.nvim",
    opts = {
      dashboard = { enabled = false },
      picker = { sources = { explorer = { layout = { layout = { position = "right" } } } } },
    },
    init = function()
      -- open the file tree on start, keep focus in the editor
      vim.api.nvim_create_autocmd("VimEnter", {
        once = true,
        callback = function()
          Snacks.explorer({ enter = false })
        end,
      })
    end,
  },
}
