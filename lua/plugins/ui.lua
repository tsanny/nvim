return {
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
