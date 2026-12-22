-- GitLens-style features
return {
  {
    "lewis6991/gitsigns.nvim",
    opts = {
      current_line_blame = true, -- author, date and message at the end of the line
      current_line_blame_opts = { delay = 400, ignore_whitespace = true },
      current_line_blame_formatter = "   <author>, <author_time:%R> · <summary>",
    },
    keys = {
      { "<leader>ub", "<cmd>Gitsigns toggle_current_line_blame<cr>", desc = "Toggle line blame" },
    },
  },
  {
    "esmuellert/codediff.nvim",
    cmd = "CodeDiff",
    keys = {
      { "<leader>gv", "<cmd>CodeDiff<cr>", desc = "Review changes side by side" },
      { "<leader>gH", "<cmd>CodeDiff history %<cr>", desc = "History of this file" },
    },
  },
}
