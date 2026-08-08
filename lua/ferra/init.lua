local M = {}

local colors = {
  night = "#2c292d", -- Different from the original Ferra's "night", which is #2b292d
  ash   = "#383539",
  umber = "#4d424b",
  bark  = "#6f5d63",
  mist  = "#d1d1e0",
  sage  = "#b1b695",
  blush = "#fecdb2",
  coral = "#ffa07a",
  rose  = "#f6b6c9",
  ember = "#e06b75",
  honey = "#f5d76e",
}

function M.setup()
  if vim.g.colors_name then vim.cmd("hi clear") end
  vim.g.colors_name = "ferra"
  vim.o.termguicolors = true
  vim.o.background = "dark"

  local h = function(group, spec) vim.api.nvim_set_hl(0, group, spec) end

  -- editor
  h("Normal",        { fg = colors.blush, bg = colors.night })
  h("NormalFloat",   { fg = colors.blush, bg = colors.ash })
  h("Visual",        { bg = colors.bark })      -- PrimarySelection
  h("Cursor",        { reverse = true })
  h("CursorLine",    { bg = colors.ash })
  h("LineNr",        { fg = colors.bark })       -- LineNumbers
  h("CursorLineNr",  { fg = colors.blush })      -- LineNumbersCursor
  h("SignColumn",    { bg = colors.night })
  h("MatchParen",    { fg = colors.night, bg = colors.bark })
  h("NonText",       { fg = colors.bark })       -- WrapMarker
  h("EndOfBuffer",   { fg = colors.night })      -- BufferPadding

  -- menu / statusline
  h("Pmenu",         { fg = colors.blush, bg = colors.ash })    -- MenuBackground
  h("PmenuSel",      { fg = colors.coral, bg = colors.ash, bold = true }) -- MenuForeground
  h("PmenuSbar",     { bg = colors.ash })
  h("PmenuThumb",    { bg = colors.umber })
  h("StatusLine",    { fg = colors.blush, bg = colors.ash })
  h("StatusLineNC",  { fg = colors.bark,  bg = colors.ash })
  h("WildMenu",      { fg = colors.coral, bg = colors.ash })
  h("Question",      { fg = colors.coral })      -- Prompt
  h("MoreMsg",       { fg = colors.coral })

  -- messages
  h("ErrorMsg",      { fg = colors.ember })      -- Error
  h("WarningMsg",    { fg = colors.honey })

  -- syntax
  h("Constant",      { fg = colors.sage })       -- value
  h("String",        { fg = colors.sage, italic = true })
  h("Type",          { fg = colors.rose, italic = true })
  h("Identifier",    { fg = colors.blush })      -- variable
  h("Function",      { fg = colors.coral })
  h("Keyword",       { fg = colors.mist })
  h("Statement",     { fg = colors.mist })
  h("Operator",      { fg = colors.mist })
  h("PreProc",       { fg = colors.blush })      -- attribute/module
  h("Comment",       { fg = colors.bark, italic = true })
  h("SpecialComment",{ fg = colors.bark, italic = true }) -- documentation
  h("Special",       { fg = colors.mist })       -- meta
  h("Structure",     { fg = colors.rose, italic = true }) -- builtin

  -- diagnostics
  h("DiagnosticError", { fg = colors.ember, bold = true })
  h("DiagnosticWarn",  { fg = colors.honey, italic = true })
  h("DiagnosticInfo",  { fg = colors.blush })
  h("DiagnosticHint",  { fg = colors.sage })

  -- markup
  h("Title",       { bold = true })
  h("markdownH1",  { fg = colors.sage, bold = true })   -- header
  h("Bold",        { bold = true })
  h("Italic",      { italic = true })
  h("markdownCode",{ fg = colors.bark })                -- mono
  h("markdownCodeBlock", { fg = colors.coral })         -- block
  h("Underlined",  { fg = colors.rose, underline = true }) -- link

  -- treesitter captures
  h("@variable",          { fg = colors.blush })
  h("@variable.builtin",  { fg = colors.rose, italic = true })
  h("@constant",          { fg = colors.sage })
  h("@constant.builtin",  { fg = colors.rose, italic = true })
  h("@module",            { fg = colors.blush })
  h("@function",          { fg = colors.coral })
  h("@function.builtin",  { fg = colors.rose, italic = true })
  h("@function.call",     { fg = colors.coral })
  h("@function.method",   { fg = colors.coral })
  h("@type",              { fg = colors.rose, italic = true })
  h("@type.builtin",      { fg = colors.rose, italic = true })
  h("@keyword",           { fg = colors.mist })
  h("@keyword.function",  { fg = colors.mist })
  h("@keyword.return",    { fg = colors.mist })
  h("@operator",          { fg = colors.mist })
  h("@string",            { fg = colors.sage, italic = true })
  h("@string.escape",     { fg = colors.honey })
  h("@character",         { fg = colors.sage })
  h("@number",            { fg = colors.sage, bold = true })
  h("@boolean",           { fg = colors.sage, bold = true })
  h("@comment",           { fg = colors.bark, italic = true })
  h("@comment.documentation", { fg = colors.bark, italic = true })
  h("@attribute",         { fg = colors.blush })
  h("@property",          { fg = colors.blush })
  h("@punctuation",       { fg = colors.mist })
  h("@punctuation.bracket", { fg = colors.blush })
  h("@tag",               { fg = colors.rose, italic = true })

  -- markup captures (markdown, etc.)
  h("@markup.heading",    { fg = colors.sage, bold = true })
  h("@markup.strong",     { bold = true })
  h("@markup.italic",     { italic = true })
  h("@markup.raw",        { fg = colors.bark })
  h("@markup.raw.block",  { fg = colors.coral })
  h("@markup.link",       { fg = colors.rose, underline = true })
  h("@markup.list",       { fg = colors.bark })
end

M.palette = colors
return M
