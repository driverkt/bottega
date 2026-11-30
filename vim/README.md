# Bottega for Vim

`colors/bottega.vim`: core UI, classic
syntax groups, `g:terminal_ansi_colors`, and groups for vim-gitgutter,
vim-signify, ALE, coc.nvim, vim-better-whitespace, fzf.vim and NERDTree.

These files are **generated** from `../nvim/colors/*.lua` by `generate.py`
(`make`, which runs `generate.mjs`), so the two stay in sync. Edit the Lua, regenerate.

## Install

    cp colors/bottega.vim ~/.vim/colors/

Then in your vimrc: `set termguicolors` and `colorscheme bottega`
256-color fallbacks (`ctermfg/ctermbg`) are included
for terminals without true color.

## What to expect

Vim has no treesitter, so highlighting depends on each language's regex
syntax file. Those leave many tokens (class names, methods, variables in
Java, for example) in the default text color. The theme only controls how
the groups Vim does assign are colored; it can't split what the syntax file
doesn't. For richer highlighting use Neovim with the treesitter theme.
