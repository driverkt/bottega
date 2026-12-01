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

let g:terminal_ansi_colors = ['#1d2730', '#ef656d', '#82cd81', '#e2cc47', '#77bcff', '#d59ef1', '#18cfdb', '#b9c6d2', '#76828d', '#ff7c82', '#98e497', '#f9e361', '#8dd3ff', '#ecb4ff', '#44e6f2', '#d2e0ec']

hi Normal guifg=#b9c6d2 ctermfg=251 guibg=#0b1822 ctermbg=233 gui=NONE cterm=NONE
hi NormalFloat guifg=#b9c6d2 ctermfg=251 guibg=#313c45 ctermbg=237 gui=NONE cterm=NONE
hi NormalNC guifg=#b9c6d2 ctermfg=251 guibg=#0b1822 ctermbg=233 gui=NONE cterm=NONE
hi FloatBorder guifg=#47525c ctermfg=239 guibg=#313c45 ctermbg=237 gui=NONE cterm=NONE
hi FloatTitle guifg=#77bcff ctermfg=111 guibg=#313c45 ctermbg=237 gui=bold cterm=bold
hi Cursor guifg=#0b1822 ctermfg=233 guibg=#d2e0ec ctermbg=254 gui=NONE cterm=NONE
hi CursorLine guibg=#1d2730 ctermbg=235 gui=NONE cterm=NONE
hi CursorLineNr guifg=#d2e0ec ctermfg=254 gui=bold cterm=bold
hi CursorColumn guibg=#1d2730 ctermbg=235 gui=NONE cterm=NONE
hi ColorColumn guibg=#1d2730 ctermbg=235 gui=NONE cterm=NONE
hi LineNr guifg=#76828d ctermfg=244 gui=NONE cterm=NONE
hi SignColumn guifg=#76828d ctermfg=244 guibg=NONE ctermbg=NONE gui=NONE cterm=NONE
hi Visual guibg=#313c45 ctermbg=237 gui=NONE cterm=NONE
hi VisualNOS guibg=#313c45 ctermbg=237 gui=NONE cterm=NONE
hi Search guifg=#0b1822 ctermfg=233 guibg=#e2cc47 ctermbg=185 gui=NONE cterm=NONE
hi IncSearch guifg=#0b1822 ctermfg=233 guibg=#fa9858 ctermbg=209 gui=NONE cterm=NONE
hi CurSearch guifg=#0b1822 ctermfg=233 guibg=#fa9858 ctermbg=209 gui=NONE cterm=NONE
hi Substitute guifg=#0b1822 ctermfg=233 guibg=#d59ef1 ctermbg=183 gui=NONE cterm=NONE
hi Pmenu guifg=#b9c6d2 ctermfg=251 guibg=#313c45 ctermbg=237 gui=NONE cterm=NONE
hi PmenuSel guifg=#0b1822 ctermfg=233 guibg=#77bcff ctermbg=111 gui=bold cterm=bold
hi PmenuSbar guibg=#313c45 ctermbg=237 gui=NONE cterm=NONE
hi PmenuThumb guibg=#47525c ctermbg=239 gui=NONE cterm=NONE
hi PmenuBorder guifg=#47525c ctermfg=239 guibg=#313c45 ctermbg=237 gui=NONE cterm=NONE
hi StatusLine guifg=#b9c6d2 ctermfg=251 guibg=#1d2730 ctermbg=235 gui=NONE cterm=NONE
hi StatusLineNC guifg=#76828d ctermfg=244 guibg=#1d2730 ctermbg=235 gui=NONE cterm=NONE
hi WinSeparator guifg=#47525c ctermfg=239 gui=NONE cterm=NONE
hi VertSplit guifg=#47525c ctermfg=239 gui=NONE cterm=NONE
hi TabLine guifg=#76828d ctermfg=244 guibg=#1d2730 ctermbg=235 gui=NONE cterm=NONE
hi TabLineFill guibg=#1d2730 ctermbg=235 gui=NONE cterm=NONE
hi TabLineSel guifg=#d2e0ec ctermfg=254 guibg=#313c45 ctermbg=237 gui=bold cterm=bold
hi Folded guifg=#76828d ctermfg=244 guibg=#1d2730 ctermbg=235 gui=italic cterm=italic
hi FoldColumn guifg=#76828d ctermfg=244 gui=NONE cterm=NONE
hi MatchParen guifg=#fa9858 ctermfg=209 gui=bold,underline cterm=bold,underline
hi NonText guifg=#47525c ctermfg=239 gui=NONE cterm=NONE
hi Whitespace guifg=#47525c ctermfg=239 gui=NONE cterm=NONE
hi SpecialKey guifg=#47525c ctermfg=239 gui=NONE cterm=NONE
hi EndOfBuffer guifg=#0b1822 ctermfg=233 gui=NONE cterm=NONE
hi Directory guifg=#77bcff ctermfg=111 gui=bold cterm=bold
hi Title guifg=#77bcff ctermfg=111 gui=bold cterm=bold
hi ModeMsg guifg=#b9c6d2 ctermfg=251 gui=NONE cterm=NONE
hi MoreMsg guifg=#82cd81 ctermfg=114 gui=NONE cterm=NONE
hi Question guifg=#18cfdb ctermfg=44 gui=NONE cterm=NONE
hi WarningMsg guifg=#e2cc47 ctermfg=185 gui=NONE cterm=NONE
hi ErrorMsg guifg=#ef656d ctermfg=203 gui=NONE cterm=NONE
hi SpellBad guisp=#ef656d gui=undercurl cterm=underline
hi SpellCap guisp=#e2cc47 gui=undercurl cterm=underline
hi SpellRare guisp=#18cfdb gui=undercurl cterm=underline
hi SpellLocal guisp=#77bcff gui=undercurl cterm=underline
hi DiffAdd guifg=#82cd81 ctermfg=114 guibg=#1d2730 ctermbg=235 gui=NONE cterm=NONE
hi DiffChange guifg=#e2cc47 ctermfg=185 guibg=#1d2730 ctermbg=235 gui=NONE cterm=NONE
hi DiffDelete guifg=#ef656d ctermfg=203 guibg=#1d2730 ctermbg=235 gui=NONE cterm=NONE
hi DiffText guifg=#18cfdb ctermfg=44 guibg=#313c45 ctermbg=237 gui=bold cterm=bold
hi Comment guifg=#76828d ctermfg=244 gui=italic cterm=italic
hi Constant guifg=#e2cc47 ctermfg=185 gui=NONE cterm=NONE
hi String guifg=#82cd81 ctermfg=114 gui=NONE cterm=NONE
hi Character guifg=#82cd81 ctermfg=114 gui=NONE cterm=NONE
hi Number guifg=#e2cc47 ctermfg=185 gui=NONE cterm=NONE
hi Boolean guifg=#d59ef1 ctermfg=183 gui=bold cterm=bold
hi Float guifg=#e2cc47 ctermfg=185 gui=NONE cterm=NONE
hi Identifier guifg=#b9c6d2 ctermfg=251 gui=NONE cterm=NONE
hi Function guifg=#77bcff ctermfg=111 gui=NONE cterm=NONE
hi Statement guifg=#77bcff ctermfg=111 gui=italic cterm=italic
hi Conditional guifg=#77bcff ctermfg=111 gui=italic cterm=italic
hi Repeat guifg=#77bcff ctermfg=111 gui=italic cterm=italic
hi Label guifg=#18cfdb ctermfg=44 gui=NONE cterm=NONE
hi Operator guifg=#99a6b1 ctermfg=248 gui=NONE cterm=NONE
hi Keyword guifg=#77bcff ctermfg=111 gui=italic cterm=italic
hi Exception guifg=#ef656d ctermfg=203 gui=NONE cterm=NONE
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
hi Debug guifg=#ef656d ctermfg=203 gui=NONE cterm=NONE
hi Underlined guifg=#77bcff ctermfg=111 gui=underline cterm=underline
hi Ignore guifg=#76828d ctermfg=244 gui=NONE cterm=NONE
hi Error guifg=#ef656d ctermfg=203 gui=bold cterm=bold
hi Todo guifg=#0b1822 ctermfg=233 guibg=#e2cc47 ctermbg=185 gui=bold cterm=bold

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
hi SelfRef guifg=#ef656d ctermfg=203 gui=italic cterm=italic
hi RegexStr guifg=#ef656d ctermfg=203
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
hi ConfigKey guifg=#fa9858 ctermfg=209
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
hi GitGutterChange guifg=#e2cc47 ctermfg=185
hi GitGutterDelete guifg=#ef656d ctermfg=203
hi! link SignifySignAdd GitGutterAdd
hi! link SignifySignChange GitGutterChange
hi! link SignifySignDelete GitGutterDelete

" --- ALE / coc.nvim diagnostics ---
hi ALEError guisp=#ef656d gui=undercurl cterm=underline
hi ALEWarning guisp=#e2cc47 gui=undercurl cterm=underline
hi ALEInfo guisp=#18cfdb gui=undercurl cterm=underline
hi ALEErrorSign guifg=#ef656d ctermfg=203
hi ALEWarningSign guifg=#e2cc47 ctermfg=185
hi ALEInfoSign guifg=#18cfdb ctermfg=44
hi! link CocErrorSign ALEErrorSign
hi! link CocWarningSign ALEWarningSign
hi! link CocInfoSign ALEInfoSign
hi! link CocHintSign ALEInfoSign
hi CocErrorHighlight guisp=#ef656d gui=undercurl cterm=underline
hi CocWarningHighlight guisp=#e2cc47 gui=undercurl cterm=underline
hi CocInfoHighlight guisp=#18cfdb gui=undercurl cterm=underline
hi CocHintHighlight guisp=#77bcff gui=undercurl cterm=underline
hi CocInlayHint guifg=#76828d guibg=#1d2730 ctermfg=244 ctermbg=235 gui=italic cterm=italic

" --- vim-better-whitespace ---
hi ExtraWhitespace guibg=#ef656d ctermbg=203

" --- fzf.vim / NERDTree / popups ---
hi! link fzf1 Statement
hi! link fzf2 Special
hi! link fzf3 Comment
hi! link NERDTreeDir Directory
hi! link NERDTreeOpenable Directory
hi! link NERDTreeClosable Directory
hi! link NERDTreeCWD Title
hi! link PopupNotification Pmenu

" C, C++, Objective-C, Swift, Rust: aligned with Neovim's Treesitter colors.
hi! link cType BuiltinType
hi! link cppType BuiltinType
hi! link cStructure Keyword
hi! link cTypedef Keyword
hi! link cppStructure Keyword
hi! link cppModifier Keyword
hi! link cConstant Boolean
hi! link cppConstant Boolean
hi! link cFormat String
hi! link objcObjDef Keyword
hi! link objcProperty Keyword
hi! link objcProtocol Keyword
hi! link objcPrincipalType BuiltinType
hi! link objcHiddenArgument SelfRef
hi! link swiftAttribute PreProc
hi! link swiftDefinitionModifier Keyword
hi! link swiftFuncDefinition Keyword
hi! link swiftTypeDefinition Keyword
hi! link swiftVarDefinition Keyword
hi! link swiftNil Boolean
hi! link rustUnsafeKeyword Keyword
hi! link rustPubScopeCrate Delimiter
hi! link objcType Type
hi! link objcClass Type
hi! link objcDeclPropAssignSemantics Constant
hi! link objcDeclPropAtomicity Constant
