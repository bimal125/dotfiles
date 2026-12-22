-- Claude Code panel, like the VS Code extension: same login, sees your open
-- file and selection, and shows edits as diffs to accept or reject.
-- Needs the claude command: mise use -g claude
local function left() vim.cmd("wincmd h") end

-- Answer Claude's open diff from any window, not just the proposed side
local function answer(cmd)
  return function()
    for _, win in ipairs(vim.api.nvim_list_wins()) do
      local buf = vim.api.nvim_win_get_buf(win)
      if vim.b[buf].claudecode_diff_tab_name then
        return vim.api.nvim_win_call(win, function() vim.cmd(cmd) end)
      end
    end
    vim.notify("No open Claude diff")
  end
end
local accept, reject = answer("ClaudeCodeDiffAccept"), answer("ClaudeCodeDiffDeny")

return {
  {
    "coder/claudecode.nvim",
    cmd = { "ClaudeCode", "ClaudeCodeFocus", "ClaudeCodeAdd", "ClaudeCodeSend", "ClaudeCodeSelectModel" },
    opts = {
      focus_after_send = true,
      terminal = {
        split_side = "right",
        split_width_percentage = 0.38,
        snacks_win_opts = { keys = { nav_left = { "<C-h>", left, mode = "t", desc = "Back to code" } } },
      },
    },
    keys = {
      { "<A-c>", "<cmd>ClaudeCodeFocus<cr>", mode = { "n", "t" }, desc = "Toggle Claude" },
      { "<A-c>", "<cmd>ClaudeCodeSend<cr>", mode = "x", desc = "Send selection to Claude" },
      { "<A-y>", accept, mode = { "n", "t" }, desc = "Accept Claude's edit" },
      { "<A-n>", reject, mode = { "n", "t" }, desc = "Reject Claude's edit" },
      { "<leader>aa", accept, desc = "Accept Claude's edit" },
      { "<leader>ad", reject, desc = "Reject Claude's edit" },
      { "<leader>am", "<cmd>ClaudeCodeSelectModel<cr>", desc = "Choose model" },
      { "<leader>as", "<cmd>ClaudeCodeTreeAdd<cr>", desc = "Add file to Claude", ft = "snacks_picker_list" },
    },
  },
}
