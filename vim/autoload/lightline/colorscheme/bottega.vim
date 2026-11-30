" Bottega -- lightline colorscheme
" GENERATED from nvim/colors/bottega.lua by vim/generate.mjs -- edit that, not this.
" Use:  let g:lightline = { 'colorscheme': 'bottega' }
" (put it in your vimrc before the theme loads; run :call lightline#colorscheme() to refresh)

let s:p = {'normal': {}, 'insert': {}, 'visual': {}, 'replace': {}, 'command': {}, 'terminal': {}, 'inactive': {}, 'tabline': {}}

let s:p.normal.left = [ ['#05111b', '#77bcff', 233, 111, 'bold'], ['#d2e0ec', '#29343d', 254, 236] ]
let s:p.normal.middle = [ ['#b9c6d2', '#162029', 251, 234] ]
let s:p.normal.right = [ ['#05111b', '#77bcff', 233, 111, 'bold'], ['#d2e0ec', '#29343d', 254, 236] ]

let s:p.insert.left = [ ['#05111b', '#82cd81', 233, 114, 'bold'], ['#d2e0ec', '#29343d', 254, 236] ]
let s:p.insert.middle = [ ['#b9c6d2', '#162029', 251, 234] ]
let s:p.insert.right = [ ['#05111b', '#82cd81', 233, 114, 'bold'], ['#d2e0ec', '#29343d', 254, 236] ]

let s:p.visual.left = [ ['#05111b', '#d59ef1', 233, 183, 'bold'], ['#d2e0ec', '#29343d', 254, 236] ]
let s:p.visual.middle = [ ['#b9c6d2', '#162029', 251, 234] ]
let s:p.visual.right = [ ['#05111b', '#d59ef1', 233, 183, 'bold'], ['#d2e0ec', '#29343d', 254, 236] ]

let s:p.replace.left = [ ['#05111b', '#ef675c', 233, 203, 'bold'], ['#d2e0ec', '#29343d', 254, 236] ]
let s:p.replace.middle = [ ['#b9c6d2', '#162029', 251, 234] ]
let s:p.replace.right = [ ['#05111b', '#ef675c', 233, 203, 'bold'], ['#d2e0ec', '#29343d', 254, 236] ]

let s:p.command.left = [ ['#05111b', '#dece49', 233, 185, 'bold'], ['#d2e0ec', '#29343d', 254, 236] ]
let s:p.command.middle = [ ['#b9c6d2', '#162029', 251, 234] ]
let s:p.command.right = [ ['#05111b', '#dece49', 233, 185, 'bold'], ['#d2e0ec', '#29343d', 254, 236] ]

let s:p.terminal.left = [ ['#05111b', '#18cfdb', 233, 44, 'bold'], ['#d2e0ec', '#29343d', 254, 236] ]
let s:p.terminal.middle = [ ['#b9c6d2', '#162029', 251, 234] ]
let s:p.terminal.right = [ ['#05111b', '#18cfdb', 233, 44, 'bold'], ['#d2e0ec', '#29343d', 254, 236] ]

let s:p.normal.error = [ ['#05111b', '#ef675c', 233, 203, 'bold'] ]
let s:p.normal.warning = [ ['#05111b', '#dece49', 233, 185, 'bold'] ]

let s:p.inactive.left = [ ['#76828d', '#162029', 244, 234], ['#76828d', '#162029', 244, 234] ]
let s:p.inactive.middle = [ ['#76828d', '#162029', 244, 234] ]
let s:p.inactive.right = [ ['#76828d', '#162029', 244, 234], ['#76828d', '#162029', 244, 234] ]

let s:p.tabline.left = [ ['#99a6b1', '#29343d', 248, 236] ]
let s:p.tabline.tabsel = [ ['#05111b', '#77bcff', 233, 111, 'bold'] ]
let s:p.tabline.middle = [ ['#76828d', '#162029', 244, 234] ]
let s:p.tabline.right = [ ['#99a6b1', '#29343d', 248, 236] ]

let g:lightline#colorscheme#bottega#palette = lightline#colorscheme#flatten(s:p)
