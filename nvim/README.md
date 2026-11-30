# Bottega for Neovim

A full colorscheme: core editor UI, treesitter captures (comments,
strings, functions, keywords, types, tags, markdown headings with a
6-level rainbow across the accent ring, diffs), LSP semantic tokens,
diagnostics, a lualine.nvim theme, and :terminal ANSI colors matching the
rest of the Bottega repo -- plus real, verified support (346 highlight
groups total) for:

- gitsigns.nvim
- telescope.nvim
- aerial.nvim
- blink.cmp
- neo-tree.nvim
- rainbow-delimiters.nvim
- todo-comments.nvim
- which-key.nvim
- better-whitespace.nvim (vim-better-whitespace)

`cheatsheet.nvim` needs no dedicated support -- it renders through
Telescope or a plain floating window, both already covered. `conform.nvim`,
`nvim-lint`, and `pkl.lua` (filetype/tooling plugins, not colorscheme
consumers) don't define their own highlight groups either.

## Syntax color roles

Treesitter captures are spread across the accent ring so no single color
dominates. Measured in real Neovim on Java and TypeScript samples
(entropy about 2.9 bits on Java, 8+ colors at 3%+ of characters):

| Color   | Used for |
|---------|----------|
| blue    | keywords (italic), functions and methods (definitions and calls) |
| cyan    | types, constructors |
| orange  | parameters, fields/properties, tag attributes |
| yellow  | numbers, constants |
| green   | strings, characters |
| magenta | builtin types, attributes, booleans, builtin constants |
| red     | return/exception/operator keywords (`new`, `throw`, `return`), builtin variables (`this`, `self`), regex |
| muted   | punctuation, operators, namespaces/modules |

Parameter coloring from treesitter applies only where a parameter is
declared; with an LSP running (for example jdtls), semantic tokens color
every use of the parameter as well.

## Install (manual copy, no plugin manager)

```
cp colors/bottega.lua ~/.config/nvim/colors/
cp lua/lualine/themes/bottega.lua ~/.config/nvim/lua/lualine/themes/
```

Then in your config:

```lua
vim.cmd.colorscheme("bottega")

require('lualine').setup({
  options = { theme = 'bottega' }
})
```

## Install (as a plugin)

This `nvim/` directory is already shaped like a plugin (`colors/` +
`lua/`), so pointing a plugin manager at it directly also works, e.g. with
lazy.nvim: `{ dir = "/path/to/bottega/nvim", name = "bottega", lazy = false, priority = 1000 }`.

## Layout

```
nvim/
├── colors/
│   └── bottega.lua
└── lua/lualine/themes/
    └── bottega.lua
```

## Notes

- No config options/`setup()` function -- these are plain single-file
  colorschemes, following Vim's classic `colors/<name>.lua` convention.
  Trade-off: no customization knobs, but zero dependencies and works the
  moment the file is in place.
- Palette and full derivation method: see `../palette.yml`.
- Not covered yet: bufferline, nvim-cmp (blink.cmp is covered, since
  that's what's actually in use), indent-blankline. Let me know if you
  want those added.
