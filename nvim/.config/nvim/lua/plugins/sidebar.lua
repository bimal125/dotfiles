-- Narrow file tree that widens only while the selected name does not fit
local MIN, MAX = 26, 70

local function wanted_width(item)
  if not item or not item.file then return MIN end
  local depth, parent = 0, item.parent
  while parent do depth, parent = depth + 1, parent.parent end
  local name = vim.fn.fnamemodify(item.file, ":t")
  -- margin + tree lines + icon + name + space, plus room for the Git mark
  local need = 1 + depth * 2 + 3 + vim.api.nvim_strwidth(name) + 1 + (item.status and 3 or 0)
  return math.max(MIN, math.min(need, MAX, math.floor(vim.o.columns * 0.6)))
end

local function resize(picker, width)
  local root = picker.layout and picker.layout.root
  if not root or not root:win_valid() then return end
  if vim.api.nvim_win_get_width(root.win) ~= width then
    vim.api.nvim_win_set_width(root.win, width) -- Snacks refits its contents on WinResized
  end
end

local function fit(picker)
  vim.schedule(function()
    if picker.closed then return end
    resize(picker, picker:is_focused() and wanted_width(picker:current()) or MIN)
  end)
end

return {
  "folke/snacks.nvim",
  opts = {
    picker = {
      sources = {
        explorer = {
          layout = { layout = { width = MIN, min_width = MIN } },
          on_change = fit,
          on_show = function(picker)
            local group = vim.api.nvim_create_augroup("sidebar_width", { clear = true })
            vim.api.nvim_create_autocmd("WinEnter", {
              group = group,
              callback = function()
                if picker.closed then return true end
                fit(picker)
              end,
            })
          end,
        },
      },
    },
  },
}
