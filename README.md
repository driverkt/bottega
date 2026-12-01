# Bottega

A dark color scheme whose accent ring is seeded from Pantone's 2026 colors
and re-tuned in OKLCH to a shared lightness, on a deep blue background.

<img src="docs/palette.svg" alt="Bottega palette: seven accents, seven bright accents and eight neutrals on a deep blue background" width="812">

## Palette

| Role | Normal | Bright |
| --- | --- | --- |
| red | `#ef656d` | `#ff7c82` |
| orange | `#ff9369` | `#ffa97f` |
| yellow | `#e4cb46` | `#fce260` |
| green | `#82cd81` | `#98e497` |
| cyan | `#18cfdb` | `#44e6f2` |
| blue | `#77bcff` | `#8dd3ff` |
| magenta | `#d59ef1` | `#ecb4ff` |

| Neutral | Hex |
| --- | --- |
| bg | `#0b1822` |
| bg_highlight | `#1d2730` |
| bg_elevated | `#313c45` |
| border | `#47525c` |
| fg_dim | `#76828d` |
| fg_muted | `#99a6b1` |
| fg | `#b9c6d2` |
| fg_bright | `#d2e0ec` |

The accents share one lightness and chroma (OKLCH L 0.78, C 0.13), with
deliberate exceptions for red, orange and yellow so each reads as itself
instead of drifting toward pink, salmon or olive. Bright variants add 0.07
lightness. The neutrals are a low-chroma ramp at the background's own hue.
See `palette.yml` for the full spec and derivation; it's the single source of
truth every file below is generated from.

## Layout

```
bottega/
├── palette.yml                           source of truth for every color
├── ghostty/bottega                       copy to ~/.config/ghostty/themes/
├── fzf/bottega.sh                        source in .zshrc
├── vivid/bottega.yml                     LS_COLORS theme for vivid
├── btm/bottega.toml                      bottom's [colors] section
├── zsh-syntax-highlighting/bottega.zsh
├── nvim/colors/bottega.lua               full colorscheme
├── nvim/lua/lualine/themes/bottega.lua
├── vim/colors/bottega.vim                generated from nvim
├── vim/autoload/lightline/colorscheme/bottega.vim
├── vscode/ zed/ intellij/                generated from nvim
├── docs/palette.svg                      the swatch image above, generated
├── Makefile, theme.json, tools/          build entry point, theme names, shared helpers
└── bat/bottega.tmTheme                   generated from vscode, see bat/README.md
```

## Building

The Neovim theme is the source of truth for the editor files. After editing a
color in `nvim/colors/`, run `make` to regenerate the rest (Vim, VS Code, Zed,
IntelliJ and the swatch image). It needs only `make` and Node 18+; there is
nothing to install.

```sh
make            # rebuild whatever is out of date
make -B         # rebuild everything
make vscode     # one tool: vim, vscode, zed, intellij or docs
make dist       # rebuild and zip the repo
make clean      # delete generated files
```

Each generated tool has its own `Makefile` and `generate.mjs`; the top-level
Makefile just calls into them.
