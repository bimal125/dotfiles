return {
  -- Harpoon: Space H marks a file, Space 1-9 jumps to it, Ctrl+E edits the list
  {
    "ThePrimeagen/harpoon",
    keys = function(_, keys)
      keys = vim.tbl_filter(function(k) return k[1] ~= "<leader>h" end, keys) -- NvChad terminal key
      keys[#keys + 1] = {
        "<C-e>",
        function()
          local harpoon = require("harpoon")
          harpoon.ui:toggle_quick_menu(harpoon:list())
        end,
        desc = "Harpoon menu",
      }
      return keys
    end,
  },
  -- Ctrl+H/J/K/L continues into tmux panes (other half is in tmux.conf)
  {
    "christoomey/vim-tmux-navigator",
    cmd = { "TmuxNavigateLeft", "TmuxNavigateDown", "TmuxNavigateUp", "TmuxNavigateRight" },
    init = function() vim.g.tmux_navigator_no_mappings = 1 end,
    keys = {
      { "<C-h>", "<cmd>TmuxNavigateLeft<cr>", desc = "Go left" },
      { "<C-j>", "<cmd>TmuxNavigateDown<cr>", desc = "Go down" },
      { "<C-k>", "<cmd>TmuxNavigateUp<cr>", desc = "Go up" },
      { "<C-l>", "<cmd>TmuxNavigateRight<cr>", desc = "Go right" },
    },
  },
}
