local ok, fzf = pcall(require, "fzf-lua")
if not ok then
  return
end

local actions = require("fzf-lua.actions")

fzf.setup({
  defaults = { color_icons = false, git_icons = false },
  winopts = { backdrop = 85 },
  keymap = {
    builtin = {
      ["<C-f>"] = "preview-page-down",
      ["<C-b>"] = "preview-page-up",
      ["<C-p>"] = "toggle-preview",
    },
    fzf = {
      ["ctrl-a"] = "toggle-all",
      ["ctrl-t"] = "first",
      ["ctrl-g"] = "last",
      ["ctrl-d"] = "half-page-down",
      ["ctrl-u"] = "half-page-up",
    }
  },
  actions = {
    files = {
      ["alt-t"] = actions.file_tabedit, -- Явно прив'язуємо відкриття у новій вкладці
      ["ctrl-q"] = actions.file_sel_to_qf,
      ["ctrl-n"] = actions.toggle_ignore,
      ["ctrl-h"] = actions.toggle_hidden,
      ["enter"]  = actions.file_edit_or_qf,
    }
  }
})
