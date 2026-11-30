" Bottega -- Vim colorscheme
" GENERATED from nvim/colors/bottega.lua by vim/generate.mjs -- edit that, not this.
" Install: copy to ~/.vim/colors/ then:  :colorscheme bottega
" For true color put `set termguicolors` in your vimrc (cterm fallbacks are
" provided for 256-color terminals). Palette: see ../../palette.yml.

hi clear
if exists("syntax_on")
  syntax reset
endif
set background=dark
let g:colors_name = "bottega"

let g:terminal_ansi_colors = ['#162029', '#ef675c', '#82cd81', '#dece49', '#77bcff', '#d59ef1', '#18cfdb', '#b9c6d2', '#76828d', '#ff7e71', '#98e497', '#f5e563', '#8dd3ff', '#ecb4ff', '#44e6f2', '#d2e0ec']

hi Normal guifg=#b9c6d2 ctermfg=251 guibg=#05111b ctermbg=233 gui=NONE cterm=NONE
hi NormalFloat guifg=#b9c6d2 ctermfg=251 guibg=#29343d ctermbg=236 gui=NONE cterm=NONE
hi NormalNC guifg=#b9c6d2 ctermfg=251 guibg=#05111b ctermbg=233 gui=NONE cterm=NONE
hi FloatBorder guifg=#434e58 ctermfg=239 guibg=#29343d ctermbg=236 gui=NONE cterm=NONE
hi FloatTitle guifg=#77bcff ctermfg=111 guibg=#29343d ctermbg=236 gui=bold cterm=bold
hi Cursor guifg=#05111b ctermfg=233 guibg=#d2e0ec ctermbg=254 gui=NONE cterm=NONE
hi CursorLine guibg=#162029 ctermbg=234 gui=NONE cterm=NONE
hi CursorLineNr guifg=#d2e0ec ctermfg=254 gui=bold cterm=bold
hi CursorColumn guibg=#162029 ctermbg=234 gui=NONE cterm=NONE
hi ColorColumn guibg=#162029 ctermbg=234 gui=NONE cterm=NONE
hi LineNr guifg=#76828d ctermfg=244 gui=NONE cterm=NONE
hi SignColumn guifg=#76828d ctermfg=244 guibg=NONE ctermbg=NONE gui=NONE cterm=NONE
hi Visual guibg=#29343d ctermbg=236 gui=NONE cterm=NONE
hi VisualNOS guibg=#29343d ctermbg=236 gui=NONE cterm=NONE
hi Search guifg=#05111b ctermfg=233 guibg=#dece49 ctermbg=185 gui=NONE cterm=NONE
hi IncSearch guifg=#05111b ctermfg=233 guibg=#ff9369 ctermbg=209 gui=NONE cterm=NONE
hi CurSearch guifg=#05111b ctermfg=233 guibg=#ff9369 ctermbg=209 gui=NONE cterm=NONE
hi Substitute guifg=#05111b ctermfg=233 guibg=#d59ef1 ctermbg=183 gui=NONE cterm=NONE
hi Pmenu guifg=#b9c6d2 ctermfg=251 guibg=#29343d ctermbg=236 gui=NONE cterm=NONE
hi PmenuSel guifg=#05111b ctermfg=233 guibg=#77bcff ctermbg=111 gui=bold cterm=bold
hi PmenuSbar guibg=#29343d ctermbg=236 gui=NONE cterm=NONE
hi PmenuThumb guibg=#434e58 ctermbg=239 gui=NONE cterm=NONE
hi PmenuBorder guifg=#434e58 ctermfg=239 guibg=#29343d ctermbg=236 gui=NONE cterm=NONE
hi StatusLine guifg=#b9c6d2 ctermfg=251 guibg=#162029 ctermbg=234 gui=NONE cterm=NONE
hi StatusLineNC guifg=#76828d ctermfg=244 guibg=#162029 ctermbg=234 gui=NONE cterm=NONE
hi WinSeparator guifg=#434e58 ctermfg=239 gui=NONE cterm=NONE
hi VertSplit guifg=#434e58 ctermfg=239 gui=NONE cterm=NONE
hi TabLine guifg=#76828d ctermfg=244 guibg=#162029 ctermbg=234 gui=NONE cterm=NONE
hi TabLineFill guibg=#162029 ctermbg=234 gui=NONE cterm=NONE
hi TabLineSel guifg=#d2e0ec ctermfg=254 guibg=#29343d ctermbg=236 gui=bold cterm=bold
hi Folded guifg=#76828d ctermfg=244 guibg=#162029 ctermbg=234 gui=italic cterm=italic
hi FoldColumn guifg=#76828d ctermfg=244 gui=NONE cterm=NONE
hi MatchParen guifg=#ff9369 ctermfg=209 gui=bold,underline cterm=bold,underline
hi NonText guifg=#434e58 ctermfg=239 gui=NONE cterm=NONE
hi Whitespace guifg=#434e58 ctermfg=239 gui=NONE cterm=NONE
hi SpecialKey guifg=#434e58 ctermfg=239 gui=NONE cterm=NONE
hi EndOfBuffer guifg=#05111b ctermfg=233 gui=NONE cterm=NONE
hi Directory guifg=#77bcff ctermfg=111 gui=bold cterm=bold
hi Title guifg=#77bcff ctermfg=111 gui=bold cterm=bold
hi ModeMsg guifg=#b9c6d2 ctermfg=251 gui=NONE cterm=NONE
hi MoreMsg guifg=#82cd81 ctermfg=114 gui=NONE cterm=NONE
hi Question guifg=#18cfdb ctermfg=44 gui=NONE cterm=NONE
hi WarningMsg guifg=#dece49 ctermfg=185 gui=NONE cterm=NONE
hi ErrorMsg guifg=#ef675c ctermfg=203 gui=NONE cterm=NONE
hi SpellBad guisp=#ef675c gui=undercurl cterm=underline
hi SpellCap guisp=#dece49 gui=undercurl cterm=underline
hi SpellRare guisp=#18cfdb gui=undercurl cterm=underline
hi SpellLocal guisp=#77bcff gui=undercurl cterm=underline
hi DiffAdd guifg=#82cd81 ctermfg=114 guibg=#162029 ctermbg=234 gui=NONE cterm=NONE
hi DiffChange guifg=#dece49 ctermfg=185 guibg=#162029 ctermbg=234 gui=NONE cterm=NONE
hi DiffDelete guifg=#ef675c ctermfg=203 guibg=#162029 ctermbg=234 gui=NONE cterm=NONE
hi DiffText guifg=#18cfdb ctermfg=44 guibg=#29343d ctermbg=236 gui=bold cterm=bold
hi Comment guifg=#76828d ctermfg=244 gui=italic cterm=italic
hi Constant guifg=#dece49 ctermfg=185 gui=NONE cterm=NONE
hi String guifg=#82cd81 ctermfg=114 gui=NONE cterm=NONE
hi Character guifg=#82cd81 ctermfg=114 gui=NONE cterm=NONE
hi Number guifg=#dece49 ctermfg=185 gui=NONE cterm=NONE
hi Boolean guifg=#d59ef1 ctermfg=183 gui=bold cterm=bold
hi Float guifg=#dece49 ctermfg=185 gui=NONE cterm=NONE
hi Identifier guifg=#b9c6d2 ctermfg=251 gui=NONE cterm=NONE
hi Function guifg=#77bcff ctermfg=111 gui=NONE cterm=NONE
hi Statement guifg=#77bcff ctermfg=111 gui=italic cterm=italic
hi Conditional guifg=#77bcff ctermfg=111 gui=italic cterm=italic
hi Repeat guifg=#77bcff ctermfg=111 gui=italic cterm=italic
hi Label guifg=#18cfdb ctermfg=44 gui=NONE cterm=NONE
hi Operator guifg=#99a6b1 ctermfg=248 gui=NONE cterm=NONE
hi Keyword guifg=#77bcff ctermfg=111 gui=italic cterm=italic
hi Exception guifg=#ef675c ctermfg=203 gui=NONE cterm=NONE
hi PreProc guifg=#d59ef1 ctermfg=183 gui=NONE cterm=NONE
hi Include guifg=#77bcff ctermfg=111 gui=italic cterm=italic
hi Define guifg=#d59ef1 ctermfg=183 gui=NONE cterm=NONE
hi Macro guifg=#d59ef1 ctermfg=183 gui=NONE cterm=NONE
hi PreCondit guifg=#d59ef1 ctermfg=183 gui=NONE cterm=NONE
hi Type guifg=#18cfdb ctermfg=44 gui=NONE cterm=NONE
hi StorageClass guifg=#77bcff ctermfg=111 gui=italic cterm=italic
hi Structure guifg=#18cfdb ctermfg=44 gui=NONE cterm=NONE
hi Typedef guifg=#18cfdb ctermfg=44 gui=bold cterm=bold
hi Special guifg=#d59ef1 ctermfg=183 gui=NONE cterm=NONE
hi SpecialChar guifg=#d59ef1 ctermfg=183 gui=NONE cterm=NONE
hi Tag guifg=#77bcff ctermfg=111 gui=NONE cterm=NONE
hi Delimiter guifg=#99a6b1 ctermfg=248 gui=NONE cterm=NONE
hi SpecialComment guifg=#76828d ctermfg=244 gui=italic cterm=italic
hi Debug guifg=#ef675c ctermfg=203 gui=NONE cterm=NONE
hi Underlined guifg=#77bcff ctermfg=111 gui=underline cterm=underline
hi Ignore guifg=#76828d ctermfg=244 gui=NONE cterm=NONE
hi Error guifg=#ef675c ctermfg=203 gui=bold cterm=bold
hi Todo guifg=#05111b ctermfg=233 guibg=#dece49 ctermbg=185 gui=bold cterm=bold

" --- language groups mirroring the Neovim treesitter roles (red keywords:
"     return/throw/break/new/instanceof) ---
hi! link javaStatement Exception
hi! link javaExceptions Exception
hi! link javaOperator Exception
hi! link typescriptStatementKeyword Exception
hi! link typescriptExceptions Exception
hi! link typescriptOperator Exception
hi! link javaScriptStatement Exception
hi! link javaScriptOperator Exception

" --- cross-editor audit: mirror Neovim roles where Vim's syntax groups allow ---
hi BuiltinType guifg=#d59ef1 ctermfg=183 gui=italic cterm=italic
hi SelfRef guifg=#ef675c ctermfg=203 gui=italic cterm=italic
hi RegexStr guifg=#ef675c ctermfg=203
" built-in/primitive types: magenta italic
hi! link typescriptPredefinedType BuiltinType
hi! link javaType BuiltinType
hi! link goType BuiltinType
hi! link goFloats BuiltinType
hi! link goComplexes BuiltinType
hi! link goSignedInts BuiltinType
hi! link goUnsignedInts BuiltinType
hi! link rustType BuiltinType
" these default-link to rustType; keep them as ordinary types (cyan)
hi! link rustDeriveTrait Type
hi! link rustEnum Type
hi! link rustTrait Type
hi! link rustStorage StorageClass
" language constants (nil/null/true/false, Some/None/Ok/Err): magenta
hi! link javaConstant Boolean
hi! link goPredefinedIdentifiers Boolean
hi! link luaConstant Boolean
hi! link rustEnumVariant Boolean
" this/self: red italic
hi! link typescriptIdentifier SelfRef
hi! link javaTypedef SelfRef
hi! link rustSelf SelfRef
" TypeScript keywords: import/export/const/let/enum are blue, try/as are red, regex is red
hi! link typescriptImport Keyword
hi! link typescriptExport Keyword
hi! link typescriptImportType Keyword
hi! link typescriptVariable Keyword
hi! link typescriptEnumKeyword Keyword
hi! link typescriptTry Exception
hi! link typescriptCastKeyword Exception
hi! link typescriptRegexpString RegexStr
hi! link typescriptInterfaceName Type
" Python: logical/membership operators are red; decorators are magenta
hi! link pythonOperator Exception
hi! link pythonDecorator PreProc
hi! link pythonDecoratorName PreProc
" Rust module paths are muted, like namespaces
hi! link rustModPath Delimiter
" HTML attribute names are properties (orange)
hi! link htmlArg ConfigKey

" --- config-file keys (JSON/YAML/TOML): properties, orange, as in Neovim ---
hi ConfigKey guifg=#ff9369 ctermfg=209
hi! link jsonKeyword ConfigKey
hi! link yamlBlockMappingKey ConfigKey
hi! link yamlFlowMappingKey ConfigKey
hi! link tomlKey ConfigKey
hi! link tomlTable ConfigKey
hi! link tomlTableArray ConfigKey

" --- CSS property names, same role ---
hi! link cssProp ConfigKey
hi! link cssCustomProp ConfigKey
hi! link cssBackgroundProp ConfigKey
hi! link cssBorderProp ConfigKey
hi! link cssBoxProp ConfigKey
hi! link cssColorProp ConfigKey
hi! link cssFontProp ConfigKey
hi! link cssGridProp ConfigKey
hi! link cssFlexibleBoxProp ConfigKey
hi! link cssListProp ConfigKey
hi! link cssMultiColumnProp ConfigKey
hi! link cssPositioningProp ConfigKey
hi! link cssTextProp ConfigKey
hi! link cssTransformProp ConfigKey
hi! link cssTransitionProp ConfigKey
hi! link cssAnimationProp ConfigKey
hi! link cssUIProp ConfigKey
hi! link cssIEUIProp ConfigKey
hi! link cssAuralProp ConfigKey
hi! link cssPagingProp ConfigKey
hi! link cssPrintProp ConfigKey
hi! link cssRenderProp ConfigKey
hi! link cssGeneratedContentProp ConfigKey
hi! link cssTableProp ConfigKey
hi! link cssDimensionProp ConfigKey
hi! link cssMobileTextProp ConfigKey
hi! link cssHyerlinkProp ConfigKey

" --- vim-gitgutter / vim-signify ---
hi GitGutterAdd guifg=#82cd81 ctermfg=114
hi GitGutterChange guifg=#dece49 ctermfg=185
hi GitGutterDelete guifg=#ef675c ctermfg=203
hi! link SignifySignAdd GitGutterAdd
hi! link SignifySignChange GitGutterChange
hi! link SignifySignDelete GitGutterDelete

" --- ALE / coc.nvim diagnostics ---
hi ALEError guisp=#ef675c gui=undercurl cterm=underline
hi ALEWarning guisp=#dece49 gui=undercurl cterm=underline
hi ALEInfo guisp=#18cfdb gui=undercurl cterm=underline
hi ALEErrorSign guifg=#ef675c ctermfg=203
hi ALEWarningSign guifg=#dece49 ctermfg=185
hi ALEInfoSign guifg=#18cfdb ctermfg=44
hi! link CocErrorSign ALEErrorSign
hi! link CocWarningSign ALEWarningSign
hi! link CocInfoSign ALEInfoSign
hi! link CocHintSign ALEInfoSign
hi CocErrorHighlight guisp=#ef675c gui=undercurl cterm=underline
hi CocWarningHighlight guisp=#dece49 gui=undercurl cterm=underline
hi CocInfoHighlight guisp=#18cfdb gui=undercurl cterm=underline
hi CocHintHighlight guisp=#77bcff gui=undercurl cterm=underline
hi CocInlayHint guifg=#76828d guibg=#162029 ctermfg=244 ctermbg=234 gui=italic cterm=italic

" --- vim-better-whitespace ---
hi ExtraWhitespace guibg=#ef675c ctermbg=203

" --- fzf.vim / NERDTree / popups ---
hi! link fzf1 Statement
hi! link fzf2 Special
hi! link fzf3 Comment
hi! link NERDTreeDir Directory
hi! link NERDTreeOpenable Directory
hi! link NERDTreeClosable Directory
hi! link NERDTreeCWD Title
hi! link PopupNotification Pmenu
