-- Elliot's terminal, adapted from supplied frames (approximate colors).
-- Self-contained Termcraft profile; no theme plugin needed.
vim.o.termguicolors = true
vim.o.background = "dark"
vim.cmd.colorscheme("default")
vim.g.colors_name = "mr-robot"

local c = {
  bg = "#000000", bg_dark = "#080808", bg_light = "#151515",
  selection = "#343434", border = "#444444",
  fg = "#c0c0c0", fg_bright = "#dedede", white = "#eeeeee",
  accent = "#aab8c5", green = "#a5b8a6", blue = "#aab8c5",
  quartz = "#a0a0a0", purple = "#b5a8bb", brown = "#d4b483",
  red = "#e07078", red_bright = "#ff7b84",
}
local hl = vim.api.nvim_set_hl
local function link(group, target) hl(0, group, { link = target }) end

hl(0, "Normal", { fg = c.fg, bg = c.bg })
hl(0, "NormalFloat", { fg = c.fg, bg = c.bg_light })
hl(0, "FloatBorder", { fg = c.border, bg = c.bg_light })
hl(0, "Cursor", { fg = c.bg, bg = c.fg })
hl(0, "CursorLine", { bg = c.bg_light })
hl(0, "CursorLineNr", { fg = c.accent, bold = true })
hl(0, "LineNr", { fg = "#888888" })
hl(0, "ColorColumn", { bg = c.bg_light })
hl(0, "Visual", { bg = c.selection })
hl(0, "Search", { fg = c.bg, bg = c.accent })
hl(0, "IncSearch", { fg = c.bg, bg = c.fg_bright })
hl(0, "MatchParen", { bg = c.selection, bold = true })
hl(0, "StatusLine", { fg = c.white, bg = c.bg_light })
hl(0, "StatusLineNC", { fg = c.quartz, bg = c.bg_light })
hl(0, "WinSeparator", { fg = c.border })
hl(0, "Pmenu", { fg = c.fg, bg = c.bg_light })
hl(0, "PmenuSel", { fg = c.bg, bg = c.accent, bold = true })
hl(0, "PmenuSbar", { bg = c.selection })
hl(0, "PmenuThumb", { bg = c.quartz })
hl(0, "TabLine", { fg = c.quartz, bg = c.bg_light })
hl(0, "TabLineSel", { fg = c.accent, bg = c.bg_light, bold = true })
hl(0, "Folded", { fg = c.quartz, bg = c.bg_light })
hl(0, "Directory", { fg = c.blue, bold = true })

hl(0, "Comment", { fg = c.quartz, italic = true })
hl(0, "String", { fg = c.green })
hl(0, "Character", { fg = c.green })
hl(0, "Keyword", { fg = c.accent, bold = true })
hl(0, "Statement", { fg = c.accent })
hl(0, "Conditional", { fg = c.accent })
hl(0, "Repeat", { fg = c.accent })
hl(0, "Exception", { fg = c.accent })
hl(0, "PreProc", { fg = c.quartz })
hl(0, "Include", { fg = c.accent })
hl(0, "Function", { fg = c.blue })
hl(0, "Identifier", { fg = c.fg_bright })
hl(0, "Type", { fg = c.quartz })
hl(0, "Constant", { fg = c.purple })
hl(0, "Number", { fg = c.purple })
hl(0, "Boolean", { fg = c.purple })
hl(0, "Special", { fg = c.purple })
hl(0, "Error", { fg = c.red_bright, bold = true })
hl(0, "WarningMsg", { fg = c.brown })
hl(0, "Todo", { fg = c.bg, bg = c.accent, bold = true })

for group, target in pairs({
  ["@comment"] = "Comment", ["@string"] = "String", ["@character"] = "Character",
  ["@keyword"] = "Keyword", ["@keyword.function"] = "Keyword",
  ["@keyword.conditional"] = "Conditional", ["@keyword.repeat"] = "Repeat",
  ["@function"] = "Function", ["@function.call"] = "Function",
  ["@method"] = "Function", ["@method.call"] = "Function",
  ["@variable"] = "Identifier", ["@variable.parameter"] = "Identifier",
  ["@type"] = "Type", ["@type.builtin"] = "Type",
  ["@constant"] = "Constant", ["@number"] = "Number",
  ["@boolean"] = "Boolean", ["@preproc"] = "PreProc",
}) do link(group, target) end

hl(0, "DiagnosticError", { fg = c.red_bright })
hl(0, "DiagnosticWarn", { fg = c.brown })
hl(0, "DiagnosticInfo", { fg = c.blue })
hl(0, "DiagnosticHint", { fg = c.quartz })
hl(0, "DiagnosticUnderlineError", { undercurl = true, sp = c.red })
hl(0, "DiagnosticUnderlineWarn", { undercurl = true, sp = c.brown })
hl(0, "DiffAdd", { fg = c.green, bg = c.bg_light })
hl(0, "DiffDelete", { fg = c.red_bright, bg = c.bg_light })
hl(0, "DiffChange", { fg = c.blue, bg = c.bg_light })
hl(0, "Added", { fg = c.green })
hl(0, "Removed", { fg = c.red_bright })
hl(0, "Changed", { fg = c.blue })

-- FzfLua defines fixed colors of its own; keep its UI within this palette.
for group, color in pairs({
  FzfLuaHeaderBind = c.accent, FzfLuaHeaderText = c.fg,
  FzfLuaPathColNr = c.quartz, FzfLuaPathLineNr = c.blue,
  FzfLuaLivePrompt = c.accent, FzfLuaLiveSym = c.accent,
  FzfLuaBufNr = c.quartz, FzfLuaBufFlagCur = c.accent,
  FzfLuaBufFlagAlt = c.blue, FzfLuaTabTitle = c.blue,
  FzfLuaTabMarker = c.accent, fzf1 = c.accent, fzf2 = c.green,
}) do hl(0, group, { fg = color }) end

local terminal = {
  c.bg_dark, "#ce6a73", c.green, c.brown, c.blue, c.purple,
  c.quartz, c.fg, c.selection, c.red_bright, c.green, c.brown,
  c.blue, c.purple, c.quartz, c.white,
}
for index, color in ipairs(terminal) do
  vim.g["terminal_color_" .. (index - 1)] = color
end
