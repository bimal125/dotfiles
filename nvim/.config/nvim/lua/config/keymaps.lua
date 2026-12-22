-- Keymaps are automatically loaded on the VeryLazy event
-- Default keymaps that are always set: https://github.com/LazyVim/LazyVim/blob/main/lua/lazyvim/config/keymaps.lua
-- Add any additional keymaps here

-- NvChad-style keys ---------------------------------------------------------
-- Clashing LazyVim plugin keys are switched off in lua/plugins/nvchad.lua
local map = vim.keymap.set
map("n", ";", ":", { desc = "Command mode" })
map("i", "jk", "<Esc>", { desc = "Leave insert mode" })
map("i", "<C-b>", "<Esc>^i", { desc = "Start of line" })
map("i", "<C-e>", "<End>", { desc = "End of line" })
map("i", "<C-h>", "<Left>")
map("i", "<C-l>", "<Right>")
map("i", "<C-j>", "<Down>")
map("i", "<C-k>", "<Up>")
map("n", "<C-c>", "<cmd>%y+<cr>", { desc = "Copy whole file" })
map("n", "<leader>n", "<cmd>set nu!<cr>", { desc = "Toggle line numbers" })
map("n", "<leader>rn", "<cmd>set rnu!<cr>", { desc = "Toggle relative numbers" })
map({ "n", "x" }, "<leader>fm", function() LazyVim.format({ force = true }) end, { desc = "Format file" })
map("n", "<leader>/", "gcc", { desc = "Toggle comment", remap = true })
map("x", "<leader>/", "gc", { desc = "Toggle comment", remap = true })

-- Buffers
map("n", "<Tab>", "<cmd>BufferLineCycleNext<cr>", { desc = "Next buffer" })
map("n", "<S-Tab>", "<cmd>BufferLineCyclePrev<cr>", { desc = "Previous buffer" })
pcall(vim.keymap.del, "n", "<leader>xl")
pcall(vim.keymap.del, "n", "<leader>xq")
map("n", "<leader>x", function() Snacks.bufdelete() end, { desc = "Close buffer" })
map("n", "<leader>bn", "<cmd>enew<cr>", { desc = "New buffer" })

-- File tree
map("n", "<C-n>", function() Snacks.explorer() end, { desc = "Toggle file tree" })
map("n", "<leader>e", function()
  local tree = Snacks.picker.get({ source = "explorer" })[1]
  if tree then tree:focus("list") else Snacks.explorer() end
end, { desc = "Focus file tree" })

-- Telescope
local function tel(lhs, cmd, desc) map("n", lhs, "<cmd>Telescope " .. cmd .. "<cr>", { desc = desc }) end
tel("<leader>ff", "find_files", "Find files")
tel("<leader>fa", "find_files follow=true no_ignore=true hidden=true", "Find all files")
tel("<leader>fw", "live_grep", "Search text")
tel("<leader>fb", "buffers", "Find buffers")
tel("<leader>fh", "help_tags", "Help")
tel("<leader>fo", "oldfiles", "Recent files")
tel("<leader>fz", "current_buffer_fuzzy_find", "Search in this file")
tel("<leader>ma", "marks", "Marks")
tel("<leader>cm", "git_commits", "Git commits")
tel("<leader>gt", "git_status", "Git status")
tel("<leader>th", "colorscheme enable_preview=true", "Themes")
tel("<leader>ch", "keymaps", "Cheatsheet")
map("n", "<leader>wK", "<cmd>WhichKey<cr>", { desc = "All keys" })

-- LSP
map("n", "<leader>ra", vim.lsp.buf.rename, { desc = "Rename symbol" })
map("n", "<leader>ds", vim.diagnostic.setloclist, { desc = "List diagnostics" })

-- Terminals (separate count = separate terminal)
local function term(id, win) return function() Snacks.terminal.toggle(nil, { count = id, win = win }) end end
map({ "n", "t" }, "<A-i>", term(1, { position = "float", border = "rounded", width = 0.8, height = 0.8 }), { desc = "Floating terminal" })
map({ "n", "t" }, "<A-h>", term(2, { position = "bottom", height = 0.3 }), { desc = "Horizontal terminal" })
map({ "n", "t" }, "<A-v>", term(3, { position = "right", width = 0.5 }), { desc = "Vertical terminal" })
local next_id = 10
local function new_term(win) return function() next_id = next_id + 1; Snacks.terminal.toggle(nil, { count = next_id, win = win }) end end
map("n", "<leader>h", new_term({ position = "bottom", height = 0.3 }), { desc = "New horizontal terminal" })
map("n", "<leader>v", new_term({ position = "right", width = 0.5 }), { desc = "New vertical terminal" })
map("t", "<C-x>", "<C-\\><C-n>", { desc = "Leave terminal mode" })
