-- Pick themes with <leader>th; the last one used is remembered.
-- Default: Gruvbox light, matching the Alacritty colours.
local file = vim.fn.stdpath("state") .. "/theme.json"
return {
  { "ellisonleao/gruvbox.nvim", lazy = true, opts = { contrast = "hard" } },
  { "navarasu/onedark.nvim", lazy = true },
  {
    "LazyVim/LazyVim",
    opts = {
      colorscheme = function()
        local ok, t = pcall(function() return vim.json.decode(table.concat(vim.fn.readfile(file), "\n")) end)
        if ok and t.name then
          vim.o.background = t.background
          if pcall(vim.cmd.colorscheme, t.name) then return end
        end
        vim.o.background = "light"
        vim.cmd.colorscheme("gruvbox")
      end,
    },
    init = function()
      vim.api.nvim_create_autocmd("VimLeavePre", {
        callback = function()
          if #vim.api.nvim_list_uis() == 0 or not vim.g.colors_name then return end
          vim.fn.writefile({ vim.json.encode({ name = vim.g.colors_name, background = vim.o.background }) }, file)
        end,
      })
    end,
  },
}
