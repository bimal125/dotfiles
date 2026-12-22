-- NvChad look and feel on top of LazyVim (keys are in lua/config/keymaps.lua)
return {
  -- Free the keys NvChad uses; diagnostics lists move from <leader>x to <leader>k
  {
    "folke/trouble.nvim",
    keys = {
      { "<leader>xx", false }, { "<leader>xX", false }, { "<leader>xL", false }, { "<leader>xQ", false },
      { "<leader>kx", "<cmd>Trouble diagnostics toggle<cr>", desc = "Diagnostics" },
      { "<leader>kX", "<cmd>Trouble diagnostics toggle filter.buf=0<cr>", desc = "Diagnostics (this file)" },
      { "<leader>kq", "<cmd>Trouble qflist toggle<cr>", desc = "Quickfix list" },
    },
  },
  {
    "folke/todo-comments.nvim",
    keys = {
      { "<leader>xt", false }, { "<leader>xT", false },
      { "<leader>kt", "<cmd>Trouble todo toggle<cr>", desc = "Todo comments" },
    },
  },
  { "mason-org/mason.nvim", keys = { { "<leader>cm", false } } },
  { "folke/which-key.nvim", opts = { preset = "modern", spec = { { "<leader>k", group = "diagnostics" }, { "<leader>x", desc = "Close buffer" } } } },
  { "neovim/nvim-lspconfig", opts = { servers = { ["*"] = { keys = { { "<c-k>", false, mode = "i" }, { "<a-n>", false } } } } } },

  -- NvChad has a plain command line, and this is lighter
  { "folke/noice.nvim", enabled = false },

  {
    "nvim-telescope/telescope.nvim",
    keys = { { "<leader>/", false } },
    opts = {
      defaults = {
        sorting_strategy = "ascending",
        layout_config = { horizontal = { prompt_position = "top", preview_width = 0.55 }, width = 0.87, height = 0.80 },
      },
    },
  },
  {
    "folke/snacks.nvim",
    keys = { { "<leader>n", false }, { "<leader>e", false } },
    opts = {
      scroll = { enabled = false },
      -- In the file tree, let <C-n> close it and Alt+i/h open terminals
      picker = {
        sources = {
          explorer = {
            win = {
              list = { keys = { ["<c-n>"] = "close", ["<a-i>"] = false, ["<a-h>"] = false } },
              input = { keys = { ["<c-n>"] = { "close", mode = { "n", "i" } }, ["<a-i>"] = false, ["<a-h>"] = false } },
            },
          },
        },
      },
      dashboard = {
        preset = {
          header = [[
███╗   ██╗██╗   ██╗██╗███╗   ███╗
████╗  ██║██║   ██║██║████╗ ████║
██╔██╗ ██║██║   ██║██║██╔████╔██║
██║╚██╗██║╚██╗ ██╔╝██║██║╚██╔╝██║
██║ ╚████║ ╚████╔╝ ██║██║ ╚═╝ ██║
╚═╝  ╚═══╝  ╚═══╝  ╚═╝╚═╝     ╚═╝]],
        },
      },
    },
  },
  { "akinsho/bufferline.nvim", opts = { options = { always_show_bufferline = true } } },
  {
    "nvim-lualine/lualine.nvim",
    opts = { options = { section_separators = { left = "", right = "" }, component_separators = "" } },
  },
}
