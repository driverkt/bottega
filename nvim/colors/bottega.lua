-- Bottega -- Neovim colorscheme
-- Install: copy this file to ~/.config/nvim/colors/bottega.lua
-- (and copy lua/lualine/themes/bottega.lua alongside your other
-- lua/ files if you use lualine)
-- Then: :colorscheme bottega
--
-- Palette and derivation method: see palette.yml at the repo root.

vim.cmd("hi clear")
if vim.fn.exists("syntax_on") == 1 then
  vim.cmd("syntax reset")
end
vim.o.termguicolors = true
vim.g.colors_name = "bottega"

local c = {
  bg           = "#0b1822",
  bg_highlight = "#1d2730",
  bg_elevated  = "#313c45",
  border       = "#47525c",
  fg_dim       = "#76828d",
  fg_muted     = "#99a6b1",
  fg           = "#b9c6d2",
  fg_bright    = "#d2e0ec",

  red      = "#ef656d", red_bright     = "#ff7c82",
  orange   = "#fa9858", orange_bright  = "#fdab79",
  yellow   = "#e2cc47", yellow_bright  = "#f9e361",
  green    = "#82cd81", green_bright   = "#98e497",
  cyan     = "#18cfdb", cyan_bright    = "#44e6f2",
  blue     = "#77bcff", blue_bright    = "#8dd3ff",
  magenta  = "#d59ef1", magenta_bright = "#ecb4ff",

  none = "NONE",
}

local function hl(group, opts)
  vim.api.nvim_set_hl(0, group, opts)
end

-- =========================================================================
-- Core editor UI
-- =========================================================================
hl("Normal",        { fg = c.fg, bg = c.bg })
hl("NormalFloat",   { fg = c.fg, bg = c.bg_elevated })
hl("NormalNC",      { fg = c.fg, bg = c.bg })
hl("FloatBorder",   { fg = c.border, bg = c.bg_elevated })
hl("FloatTitle",    { fg = c.blue, bg = c.bg_elevated, bold = true })

hl("Cursor",        { fg = c.bg, bg = c.fg_bright })
hl("CursorLine",    { bg = c.bg_highlight })
hl("CursorLineNr",  { fg = c.fg_bright, bold = true })
hl("CursorColumn",  { bg = c.bg_highlight })
hl("ColorColumn",   { bg = c.bg_highlight })
hl("LineNr",        { fg = c.fg_dim })
hl("SignColumn",    { fg = c.fg_dim, bg = c.none })

hl("Visual",        { bg = c.bg_elevated })
hl("VisualNOS",     { bg = c.bg_elevated })
hl("Search",        { fg = c.bg, bg = c.yellow })
hl("IncSearch",     { fg = c.bg, bg = c.orange })
hl("CurSearch",     { fg = c.bg, bg = c.orange })
hl("Substitute",    { fg = c.bg, bg = c.magenta })

hl("Pmenu",         { fg = c.fg, bg = c.bg_elevated })
hl("PmenuSel",      { fg = c.bg, bg = c.blue, bold = true })
hl("PmenuSbar",     { bg = c.bg_elevated })
hl("PmenuThumb",    { bg = c.border })
hl("PmenuBorder",   { fg = c.border, bg = c.bg_elevated })

hl("StatusLine",    { fg = c.fg, bg = c.bg_highlight })
hl("StatusLineNC",  { fg = c.fg_dim, bg = c.bg_highlight })
hl("WinSeparator",  { fg = c.border })
hl("VertSplit",     { fg = c.border })

hl("TabLine",       { fg = c.fg_dim, bg = c.bg_highlight })
hl("TabLineFill",   { bg = c.bg_highlight })
hl("TabLineSel",    { fg = c.fg_bright, bg = c.bg_elevated, bold = true })

hl("Folded",        { fg = c.fg_dim, bg = c.bg_highlight, italic = true })
hl("FoldColumn",    { fg = c.fg_dim })

hl("MatchParen",    { fg = c.orange, bold = true, underline = true })
hl("NonText",       { fg = c.border })
hl("Whitespace",    { fg = c.border })
hl("SpecialKey",    { fg = c.border })
hl("EndOfBuffer",   { fg = c.bg })
hl("Directory",     { fg = c.blue, bold = true })
hl("Title",         { fg = c.blue, bold = true })
hl("ModeMsg",       { fg = c.fg })
hl("MoreMsg",       { fg = c.green })
hl("Question",      { fg = c.cyan })
hl("WarningMsg",    { fg = c.yellow })
hl("ErrorMsg",      { fg = c.red })

hl("SpellBad",      { sp = c.red, undercurl = true })
hl("SpellCap",      { sp = c.yellow, undercurl = true })
hl("SpellRare",     { sp = c.cyan, undercurl = true })
hl("SpellLocal",    { sp = c.blue, undercurl = true })

hl("DiffAdd",       { fg = c.green, bg = c.bg_highlight })
hl("DiffChange",    { fg = c.yellow, bg = c.bg_highlight })
hl("DiffDelete",    { fg = c.red, bg = c.bg_highlight })
hl("DiffText",      { fg = c.cyan, bg = c.bg_elevated, bold = true })

-- =========================================================================
-- Treesitter (@-prefixed capture groups)
-- =========================================================================

-- Comments
hl("@comment",              { fg = c.fg_dim, italic = true })
hl("@comment.documentation",{ fg = c.fg_dim, italic = true })
hl("@comment.error",        { fg = c.red, bold = true })
hl("@comment.warning",      { fg = c.yellow, bold = true })
hl("@comment.todo",         { fg = c.bg, bg = c.yellow, bold = true })
hl("@comment.note",         { fg = c.bg, bg = c.cyan, bold = true })
hl("@comment.hint",         { fg = c.bg, bg = c.blue, bold = true })

-- Punctuation
hl("@punctuation.delimiter",{ fg = c.fg_muted })
hl("@punctuation.bracket",  { fg = c.fg_muted })
hl("@punctuation.special",  { fg = c.magenta })

-- Constants and literals
hl("@constant",              { fg = c.yellow })
hl("@constant.builtin",      { fg = c.magenta, bold = true })
hl("@constant.macro",        { fg = c.magenta })
hl("@string",                { fg = c.green })
hl("@string.documentation",  { fg = c.green, italic = true })
hl("@string.regexp",         { fg = c.red })
hl("@string.escape",         { fg = c.magenta })
hl("@string.special",        { fg = c.cyan })
hl("@string.special.symbol", { fg = c.cyan })
hl("@string.special.url",    { fg = c.cyan, underline = true })
hl("@string.special.path",   { fg = c.cyan, underline = true })
hl("@character",             { fg = c.green })
hl("@character.special",     { fg = c.magenta })
hl("@boolean",                { fg = c.magenta, bold = true })
hl("@number",                { fg = c.yellow })
hl("@number.float",          { fg = c.yellow })

-- Functions
hl("@function",         { fg = c.blue })
hl("@function.builtin", { fg = c.blue, bold = true })
hl("@function.call",    { fg = c.blue })
hl("@function.macro",   { fg = c.magenta })
hl("@function.method",  { fg = c.blue })
hl("@function.method.call", { fg = c.blue })
hl("@constructor",      { fg = c.cyan, bold = true })
hl("@parameter",        { fg = c.orange, italic = true })
hl("@variable.parameter", { fg = c.orange, italic = true })

-- Keywords
hl("@keyword",             { fg = c.blue, italic = true })
hl("@keyword.function",    { fg = c.blue, italic = true })
hl("@keyword.operator",    { fg = c.red })
hl("@keyword.return",      { fg = c.red })
hl("@keyword.import",      { fg = c.blue, italic = true })
hl("@keyword.repeat",      { fg = c.blue, italic = true })
hl("@keyword.conditional", { fg = c.blue, italic = true })
hl("@keyword.exception",   { fg = c.red })
hl("@keyword.coroutine",   { fg = c.blue, italic = true })
hl("@keyword.modifier",    { fg = c.blue, italic = true })
hl("@conditional",         { fg = c.blue })
hl("@repeat",              { fg = c.blue })
hl("@exception",           { fg = c.blue })
hl("@include",             { fg = c.blue, italic = true })
hl("@label",               { fg = c.cyan })
hl("@operator",            { fg = c.fg_muted })

-- Variables
hl("@variable",          { fg = c.fg })
hl("@variable.builtin",  { fg = c.red, italic = true })
hl("@variable.member",   { fg = c.orange })
hl("@property",          { fg = c.orange })
hl("@field",              { fg = c.orange })

-- Types
hl("@type",             { fg = c.cyan })
hl("@type.builtin",     { fg = c.magenta, italic = true })
hl("@type.definition",  { fg = c.cyan, bold = true })
hl("@type.qualifier",   { fg = c.blue, italic = true })
hl("@storageclass",     { fg = c.blue, italic = true })
hl("@attribute",        { fg = c.magenta })
hl("@namespace",         { fg = c.fg_muted, italic = true })
hl("@module",             { fg = c.fg_muted, italic = true })
hl("@symbol",             { fg = c.cyan })

-- Tags (HTML/JSX/etc.)
hl("@tag",              { fg = c.blue })
hl("@tag.attribute",    { fg = c.orange })
hl("@tag.delimiter",    { fg = c.fg_muted })

-- Markup (markdown, etc.)
hl("@markup.heading",           { fg = c.red, bold = true })
hl("@markup.heading.1",         { fg = c.red, bold = true })
hl("@markup.heading.1.markdown",{ fg = c.red, bold = true })
hl("@markup.heading.2",         { fg = c.orange, bold = true })
hl("@markup.heading.2.markdown",{ fg = c.orange, bold = true })
hl("@markup.heading.3",         { fg = c.yellow, bold = true })
hl("@markup.heading.3.markdown",{ fg = c.yellow, bold = true })
hl("@markup.heading.4",         { fg = c.green, bold = true })
hl("@markup.heading.4.markdown",{ fg = c.green, bold = true })
hl("@markup.heading.5",         { fg = c.cyan, bold = true })
hl("@markup.heading.5.markdown",{ fg = c.cyan, bold = true })
hl("@markup.heading.6",         { fg = c.blue, bold = true })
hl("@markup.heading.6.markdown",{ fg = c.blue, bold = true })
hl("@markup.strong",       { fg = c.fg_bright, bold = true })
hl("@markup.italic",       { fg = c.fg, italic = true })
hl("@markup.strikethrough",{ fg = c.fg_dim, strikethrough = true })
hl("@markup.underline",    { fg = c.fg, underline = true })
hl("@markup.link",         { fg = c.cyan })
hl("@markup.link.label",   { fg = c.blue })
hl("@markup.link.url",     { fg = c.cyan, underline = true })
hl("@markup.raw",           { fg = c.yellow, bg = c.bg_highlight })
hl("@markup.raw.block",     { fg = c.fg, bg = c.bg_highlight })
hl("@markup.list",          { fg = c.orange })
hl("@markup.list.checked",  { fg = c.green })
hl("@markup.list.unchecked",{ fg = c.fg_dim })
hl("@markup.quote",         { fg = c.fg_dim, italic = true })

-- Diff
hl("@diff.plus",  { fg = c.green })
hl("@diff.minus", { fg = c.red })
hl("@diff.delta", { fg = c.yellow })

-- =========================================================================
-- LSP semantic tokens (link to the treesitter equivalents above)
-- =========================================================================
hl("@lsp.type.class",         { link = "@type" })
hl("@lsp.type.decorator",     { link = "@attribute" })
hl("@lsp.type.enum",          { link = "@type" })
hl("@lsp.type.enumMember",    { link = "@constant" })
hl("@lsp.type.function",      { link = "@function" })
hl("@lsp.type.interface",     { link = "@type" })
hl("@lsp.type.macro",         { link = "@function.macro" })
hl("@lsp.type.method",        { link = "@function.method" })
hl("@lsp.type.namespace",     { link = "@namespace" })
hl("@lsp.type.parameter",     { link = "@variable.parameter" })
hl("@lsp.type.property",      { link = "@property" })
hl("@lsp.type.struct",        { link = "@type" })
hl("@lsp.type.type",          { link = "@type" })
hl("@lsp.type.typeParameter", { link = "@type.definition" })
hl("@lsp.type.variable",      { link = "@variable" })
hl("@lsp.mod.readonly",       { italic = true })
-- Constants have no naming convention in Go (CamelCase), so Treesitter only colors the declaration.
-- gopls and jdtls report constants as read-only, which colors every use. Scoped to Go and Java:
-- tsserver also marks every `const` local read-only.
hl("@lsp.typemod.variable.readonly.go",   { link = "@constant" })
hl("@lsp.typemod.variable.readonly.java", { link = "@constant" })
hl("@lsp.typemod.property.readonly.java", { link = "@constant" })
hl("@lsp.mod.deprecated",     { fg = c.fg_dim, strikethrough = true })
-- Standard-library symbols and `self` keep the builtin colors Treesitter gives them
-- (otherwise the class/function/variable rules above would repaint them).
for _, t in ipairs({ "class", "enum", "interface", "struct", "type" }) do
  hl("@lsp.typemod." .. t .. ".defaultLibrary", { link = "@type.builtin" })
end
hl("@lsp.typemod.function.defaultLibrary", { link = "@function.builtin" })
hl("@lsp.typemod.method.defaultLibrary",   { link = "@function.builtin" })
hl("@lsp.typemod.variable.defaultLibrary", { link = "@variable.builtin" })
hl("@lsp.type.selfParameter",              { link = "@variable.builtin" })
hl("@lsp.typemod.variable.constant",       { link = "@constant" })

-- =========================================================================
-- Diagnostics
-- =========================================================================
hl("DiagnosticError", { fg = c.red })
hl("DiagnosticWarn",  { fg = c.yellow })
hl("DiagnosticInfo",  { fg = c.cyan })
hl("DiagnosticHint",  { fg = c.blue })
hl("DiagnosticOk",    { fg = c.green })
hl("DiagnosticUnderlineError", { sp = c.red, undercurl = true })
hl("DiagnosticUnderlineWarn",  { sp = c.yellow, undercurl = true })
hl("DiagnosticUnderlineInfo",  { sp = c.cyan, undercurl = true })
hl("DiagnosticUnderlineHint",  { sp = c.blue, undercurl = true })
hl("DiagnosticVirtualTextError", { fg = c.red, bg = c.bg_highlight })
hl("DiagnosticVirtualTextWarn",  { fg = c.yellow, bg = c.bg_highlight })
hl("DiagnosticVirtualTextInfo",  { fg = c.cyan, bg = c.bg_highlight })
hl("DiagnosticVirtualTextHint",  { fg = c.blue, bg = c.bg_highlight })

hl("LspReferenceText",  { bg = c.bg_elevated })
hl("LspReferenceRead",  { bg = c.bg_elevated })
hl("LspReferenceWrite", { bg = c.bg_elevated, underline = true })
hl("LspInlayHint",      { fg = c.fg_dim, bg = c.bg_highlight, italic = true })
hl("LspSignatureActiveParameter", { fg = c.orange, bold = true })

-- =========================================================================
-- gitsigns.nvim
-- =========================================================================
hl("GitSignsAdd",          { fg = c.green })
hl("GitSignsChange",       { fg = c.yellow })
hl("GitSignsDelete",       { fg = c.red })
hl("GitSignsChangedelete", { fg = c.yellow })
hl("GitSignsTopdelete",    { fg = c.red })
hl("GitSignsUntracked",    { fg = c.cyan })
hl("GitSignsAddNr",          { fg = c.green })
hl("GitSignsChangeNr",       { fg = c.yellow })
hl("GitSignsDeleteNr",       { fg = c.red })
hl("GitSignsAddLn",          { bg = c.bg_highlight })
hl("GitSignsChangeLn",       { bg = c.bg_highlight })
hl("GitSignsDeleteLn",       { bg = c.bg_highlight })
hl("GitSignsCurrentLineBlame", { fg = c.fg_dim, italic = true })

-- =========================================================================
-- telescope.nvim
-- =========================================================================
hl("TelescopeNormal",         { fg = c.fg, bg = c.bg_elevated })
hl("TelescopeBorder",         { fg = c.border, bg = c.bg_elevated })
hl("TelescopePromptNormal",   { fg = c.fg, bg = c.bg_highlight })
hl("TelescopePromptBorder",   { fg = c.border, bg = c.bg_highlight })
hl("TelescopePromptTitle",    { fg = c.bg, bg = c.blue, bold = true })
hl("TelescopeResultsTitle",   { fg = c.bg, bg = c.cyan, bold = true })
hl("TelescopePreviewTitle",   { fg = c.bg, bg = c.green, bold = true })
hl("TelescopeSelection",      { fg = c.fg_bright, bg = c.bg_elevated, bold = true })
hl("TelescopeSelectionCaret", { fg = c.orange, bg = c.bg_elevated })
hl("TelescopeMultiSelection", { fg = c.magenta, bg = c.bg_elevated })
hl("TelescopeMatching",       { fg = c.yellow, bold = true })

-- =========================================================================
-- Terminal colors (:terminal buffers), matching the ANSI palette used
-- elsewhere in the Bottega repo
-- =========================================================================
vim.g.terminal_color_0  = c.bg_highlight
vim.g.terminal_color_1  = c.red
vim.g.terminal_color_2  = c.green
vim.g.terminal_color_3  = c.yellow
vim.g.terminal_color_4  = c.blue
vim.g.terminal_color_5  = c.magenta
vim.g.terminal_color_6  = c.cyan
vim.g.terminal_color_7  = c.fg
vim.g.terminal_color_8  = c.fg_dim
vim.g.terminal_color_9  = c.red_bright
vim.g.terminal_color_10 = c.green_bright
vim.g.terminal_color_11 = c.yellow_bright
vim.g.terminal_color_12 = c.blue_bright
vim.g.terminal_color_13 = c.magenta_bright
vim.g.terminal_color_14 = c.cyan_bright
vim.g.terminal_color_15 = c.fg_bright

-- =========================================================================
-- Classic/legacy syntax groups (foundational -- several plugins and
-- non-treesitter filetypes fall back to these rather than @-groups)
-- =========================================================================
hl("Comment",      { fg = c.fg_dim, italic = true })
hl("Constant",     { fg = c.yellow })
hl("String",       { fg = c.green })
hl("Character",    { fg = c.green })
hl("Number",       { fg = c.yellow })
hl("Boolean",      { fg = c.magenta, bold = true })
hl("Float",        { fg = c.yellow })
hl("Identifier",   { fg = c.fg })
hl("Function",     { fg = c.blue })
hl("Statement",    { fg = c.blue, italic = true })
hl("Conditional",  { fg = c.blue, italic = true })
hl("Repeat",       { fg = c.blue, italic = true })
hl("Label",        { fg = c.cyan })
hl("Operator",     { fg = c.fg_muted })
hl("Keyword",      { fg = c.blue, italic = true })
hl("Exception",    { fg = c.red })
hl("PreProc",      { fg = c.magenta })
hl("Include",      { fg = c.blue, italic = true })
hl("Define",       { fg = c.magenta })
hl("Macro",        { fg = c.magenta })
hl("PreCondit",    { fg = c.magenta })
hl("Type",         { fg = c.cyan })
hl("StorageClass", { fg = c.blue, italic = true })
hl("Structure",    { fg = c.cyan })
hl("Typedef",      { fg = c.cyan, bold = true })
hl("Special",      { fg = c.magenta })
hl("SpecialChar",  { fg = c.magenta })
hl("Tag",          { fg = c.blue })
hl("Delimiter",    { fg = c.fg_muted })
hl("SpecialComment", { fg = c.fg_dim, italic = true })
hl("Debug",        { fg = c.red })
hl("Underlined",   { fg = c.blue, underline = true })
hl("Ignore",       { fg = c.fg_dim })
hl("Error",        { fg = c.red, bold = true })
hl("Todo",         { fg = c.bg, bg = c.yellow, bold = true })

-- =========================================================================
-- aerial.nvim
-- =========================================================================
hl("AerialLine",   { link = "CursorLine" })
hl("AerialLineNC", { bg = c.bg_highlight })
hl("AerialGuide",  { fg = c.border })
hl("AerialNormal", { link = "Normal" })
local aerial_kinds = {
  Function = c.blue, Method = c.blue, Constructor = c.cyan,
  Class = c.cyan, Interface = c.cyan, Struct = c.cyan, Enum = c.cyan,
  Module = c.fg_muted, Namespace = c.fg_muted,
  Variable = c.fg, Constant = c.magenta, Property = c.fg_bright, Field = c.fg_bright,
  EnumMember = c.orange, String = c.green, Number = c.yellow, Boolean = c.magenta,
  Array = c.fg, Object = c.fg,
}
for kind, color in pairs(aerial_kinds) do
  hl("Aerial" .. kind, { fg = color })
  hl("Aerial" .. kind .. "Icon", { fg = color, bold = true })
end

-- =========================================================================
-- better-whitespace (ntpeters/vim-better-whitespace)
-- =========================================================================
hl("ExtraWhitespace", { bg = c.red })

-- =========================================================================
-- blink.cmp
-- =========================================================================
hl("BlinkCmpMenu",                   { fg = c.fg, bg = c.bg_elevated })
hl("BlinkCmpMenuBorder",             { fg = c.border, bg = c.bg_elevated })
hl("BlinkCmpMenuSelection",          { fg = c.fg_bright, bg = c.bg_highlight, bold = true })
hl("BlinkCmpScrollBarThumb",         { bg = c.border })
hl("BlinkCmpScrollBarGutter",        { bg = c.bg_elevated })
hl("BlinkCmpLabel",                  { fg = c.fg })
hl("BlinkCmpLabelDeprecated",        { fg = c.fg_dim, strikethrough = true })
hl("BlinkCmpLabelMatch",             { fg = c.yellow, bold = true })
hl("BlinkCmpLabelDetail",            { fg = c.fg_muted })
hl("BlinkCmpLabelDescription",       { fg = c.fg_muted })
hl("BlinkCmpGhostText",              { fg = c.fg_dim, italic = true })
hl("BlinkCmpSource",                 { fg = c.fg_dim })
hl("BlinkCmpDoc",                    { fg = c.fg, bg = c.bg_elevated })
hl("BlinkCmpDocBorder",              { fg = c.border, bg = c.bg_elevated })
hl("BlinkCmpDocCursorLine",          { bg = c.bg_highlight })
hl("BlinkCmpSignatureHelp",          { fg = c.fg, bg = c.bg_elevated })
hl("BlinkCmpSignatureHelpBorder",    { fg = c.border, bg = c.bg_elevated })
hl("BlinkCmpSignatureHelpActiveParameter", { fg = c.orange, bold = true })
hl("BlinkCmpKind",                   { fg = c.magenta })
local blink_kinds = {
  Text = c.fg, Method = c.blue, Function = c.blue, Constructor = c.cyan,
  Field = c.fg_bright, Variable = c.fg, Class = c.cyan, Interface = c.cyan,
  Module = c.fg_muted, Property = c.fg_bright, Unit = c.yellow, Value = c.orange,
  Enum = c.cyan, Keyword = c.blue, Snippet = c.magenta, Color = c.magenta,
  File = c.fg, Reference = c.cyan, Folder = c.blue, EnumMember = c.orange,
  Constant = c.magenta, Struct = c.cyan, Event = c.magenta, Operator = c.fg_muted,
  TypeParameter = c.cyan,
}
for kind, color in pairs(blink_kinds) do
  hl("BlinkCmpKind" .. kind, { fg = color })
end

-- =========================================================================
-- neo-tree.nvim
-- =========================================================================
hl("NeoTreeNormal",             { fg = c.fg, bg = c.bg })
hl("NeoTreeNormalNC",           { fg = c.fg, bg = c.bg })
hl("NeoTreeFloatNormal",        { fg = c.fg, bg = c.bg_elevated })
hl("NeoTreeFloatBorder",        { fg = c.border, bg = c.bg_elevated })
hl("NeoTreeFloatTitle",         { fg = c.blue, bg = c.bg_elevated, bold = true })
hl("NeoTreeCursorLine",         { bg = c.bg_highlight })
hl("NeoTreeDimText",            { fg = c.fg_dim })
hl("NeoTreeDirectoryIcon",      { fg = c.blue })
hl("NeoTreeDirectoryName",      { fg = c.blue })
hl("NeoTreeRootName",           { fg = c.blue, bold = true })
hl("NeoTreeFileName",           { fg = c.fg })
hl("NeoTreeFileNameOpened",     { fg = c.fg_bright, italic = true })
hl("NeoTreeDotfile",            { fg = c.fg_dim })
hl("NeoTreeHiddenByName",       { fg = c.fg_dim })
hl("NeoTreeIndentMarker",       { fg = c.border })
hl("NeoTreeSymbolicLinkTarget", { fg = c.cyan })
hl("NeoTreeModified",           { fg = c.yellow })
hl("NeoTreeGitAdded",           { fg = c.green })
hl("NeoTreeGitModified",        { fg = c.yellow })
hl("NeoTreeGitDeleted",         { fg = c.red })
hl("NeoTreeGitConflict",        { fg = c.red, bold = true })
hl("NeoTreeGitUntracked",       { fg = c.cyan })
hl("NeoTreeGitIgnored",         { fg = c.fg_dim })
hl("NeoTreeGitStaged",          { fg = c.green })
hl("NeoTreeGitUnstaged",        { fg = c.yellow })
hl("NeoTreeTabActive",          { fg = c.fg_bright, bg = c.bg_elevated, bold = true })
hl("NeoTreeTabInactive",        { fg = c.fg_dim, bg = c.bg_highlight })
hl("NeoTreeWinSeparator",       { fg = c.border, bg = c.bg })

-- =========================================================================
-- rainbow-delimiters.nvim (maps 1:1 onto the accent ring)
-- =========================================================================
hl("RainbowDelimiterRed",    { fg = c.red })
hl("RainbowDelimiterYellow", { fg = c.yellow })
hl("RainbowDelimiterBlue",   { fg = c.blue })
hl("RainbowDelimiterOrange", { fg = c.orange })
hl("RainbowDelimiterGreen",  { fg = c.green })
hl("RainbowDelimiterViolet", { fg = c.magenta })
hl("RainbowDelimiterCyan",   { fg = c.cyan })

-- =========================================================================
-- which-key.nvim (v3 group names)
-- =========================================================================
hl("WhichKey",           { fg = c.blue, bold = true })
hl("WhichKeyDesc",       { fg = c.fg })
hl("WhichKeyGroup",      { fg = c.blue })
hl("WhichKeyIcon",       { fg = c.cyan })
hl("WhichKeyIconAzure",  { fg = c.cyan })
hl("WhichKeyIconBlue",   { fg = c.blue })
hl("WhichKeyIconCyan",   { fg = c.cyan })
hl("WhichKeyIconGreen",  { fg = c.green })
hl("WhichKeyIconGrey",   { fg = c.fg_muted })
hl("WhichKeyIconOrange", { fg = c.orange })
hl("WhichKeyIconPurple", { fg = c.magenta })
hl("WhichKeyIconRed",    { fg = c.red })
hl("WhichKeyIconYellow", { fg = c.yellow })
hl("WhichKeyNormal",     { fg = c.fg, bg = c.bg_elevated })
hl("WhichKeyBorder",     { fg = c.border, bg = c.bg_elevated })
hl("WhichKeySeparator",  { fg = c.fg_dim })
hl("WhichKeyTitle",      { fg = c.blue, bg = c.bg_elevated, bold = true })
hl("WhichKeyValue",      { fg = c.fg_muted })

-- =========================================================================
-- cheatsheet.nvim: no dedicated highlight groups of its own -- it renders
-- through Telescope (already covered above) or a plain floating window
-- (NormalFloat/FloatBorder, already covered in the core UI section).
-- =========================================================================

-- =========================================================================
-- todo-comments.nvim (matches its default keyword set: FIX/TODO/HACK/WARN/PERF/NOTE/TEST)
-- =========================================================================
hl("TodoBgFIX",   { fg = c.bg, bg = c.red, bold = true })
hl("TodoFgFIX",   { fg = c.red })
hl("TodoSignFIX", { fg = c.red })
hl("TodoBgTODO",   { fg = c.bg, bg = c.cyan, bold = true })
hl("TodoFgTODO",   { fg = c.cyan })
hl("TodoSignTODO", { fg = c.cyan })
hl("TodoBgHACK",   { fg = c.bg, bg = c.yellow, bold = true })
hl("TodoFgHACK",   { fg = c.yellow })
hl("TodoSignHACK", { fg = c.yellow })
hl("TodoBgWARN",   { fg = c.bg, bg = c.yellow, bold = true })
hl("TodoFgWARN",   { fg = c.yellow })
hl("TodoSignWARN", { fg = c.yellow })
hl("TodoBgPERF",   { fg = c.bg, bg = c.magenta, bold = true })
hl("TodoFgPERF",   { fg = c.magenta })
hl("TodoSignPERF", { fg = c.magenta })
hl("TodoBgNOTE",   { fg = c.bg, bg = c.blue, bold = true })
hl("TodoFgNOTE",   { fg = c.blue })
hl("TodoSignNOTE", { fg = c.blue })
hl("TodoBgTEST",   { fg = c.bg, bg = c.green, bold = true })
hl("TodoFgTEST",   { fg = c.green })
hl("TodoSignTEST", { fg = c.green })
