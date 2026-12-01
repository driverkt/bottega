-- Bottega theme for lualine.nvim
-- Install: copy this file to ~/.config/nvim/lua/lualine/themes/bottega.lua
-- Then: require('lualine').setup({ options = { theme = 'bottega' } })

local c = {
  bg           = "#0b1822",
  bg_highlight = "#1d2730",
  bg_elevated  = "#313c45",
  fg           = "#b9c6d2",
  fg_bright    = "#d2e0ec",
  red          = "#ef675c",
  yellow       = "#dece49",
  green        = "#82cd81",
  blue         = "#77bcff",
  magenta      = "#d59ef1",
  fg_dim       = "#76828d",
}

local theme = {}

theme.normal = {
  a = { fg = c.bg, bg = c.blue, gui = "bold" },
  b = { fg = c.fg_bright, bg = c.bg_elevated },
  c = { fg = c.fg, bg = c.bg_highlight },
}
theme.insert = {
  a = { fg = c.bg, bg = c.green, gui = "bold" },
  b = { fg = c.fg_bright, bg = c.bg_elevated },
  c = { fg = c.fg, bg = c.bg_highlight },
}
theme.visual = {
  a = { fg = c.bg, bg = c.magenta, gui = "bold" },
  b = { fg = c.fg_bright, bg = c.bg_elevated },
  c = { fg = c.fg, bg = c.bg_highlight },
}
theme.replace = {
  a = { fg = c.bg, bg = c.red, gui = "bold" },
  b = { fg = c.fg_bright, bg = c.bg_elevated },
  c = { fg = c.fg, bg = c.bg_highlight },
}
theme.command = {
  a = { fg = c.bg, bg = c.yellow, gui = "bold" },
  b = { fg = c.fg_bright, bg = c.bg_elevated },
  c = { fg = c.fg, bg = c.bg_highlight },
}
theme.inactive = {
  a = { fg = c.fg_dim, bg = c.bg_highlight },
  b = { fg = c.fg_dim, bg = c.bg_highlight },
  c = { fg = c.fg_dim, bg = c.bg_highlight },
}

return theme
