" Bottega -- lightline colorscheme
" GENERATED from nvim/colors/bottega.lua by vim/generate.mjs -- edit that, not this.
" Use:  let g:lightline = { 'colorscheme': 'bottega' }
" (put it in your vimrc before the theme loads; run :call lightline#colorscheme() to refresh)

let s:p = {'normal': {}, 'insert': {}, 'visual': {}, 'replace': {}, 'command': {}, 'terminal': {}, 'inactive': {}, 'tabline': {}}

let s:p.normal.left = [ [['#0b1822', 233], ['#77bcff', 111], 'bold'], [['#d2e0ec', 254], ['#313c45', 237]] ]
let s:p.normal.middle = [ [['#b9c6d2', 251], ['#1d2730', 235]] ]
let s:p.normal.right = [ [['#0b1822', 233], ['#77bcff', 111], 'bold'], [['#d2e0ec', 254], ['#313c45', 237]] ]

let s:p.insert.left = [ [['#0b1822', 233], ['#82cd81', 114], 'bold'], [['#d2e0ec', 254], ['#313c45', 237]] ]
let s:p.insert.middle = [ [['#b9c6d2', 251], ['#1d2730', 235]] ]
let s:p.insert.right = [ [['#0b1822', 233], ['#82cd81', 114], 'bold'], [['#d2e0ec', 254], ['#313c45', 237]] ]

let s:p.visual.left = [ [['#0b1822', 233], ['#d59ef1', 183], 'bold'], [['#d2e0ec', 254], ['#313c45', 237]] ]
let s:p.visual.middle = [ [['#b9c6d2', 251], ['#1d2730', 235]] ]
let s:p.visual.right = [ [['#0b1822', 233], ['#d59ef1', 183], 'bold'], [['#d2e0ec', 254], ['#313c45', 237]] ]

let s:p.replace.left = [ [['#0b1822', 233], ['#ef675c', 203], 'bold'], [['#d2e0ec', 254], ['#313c45', 237]] ]
let s:p.replace.middle = [ [['#b9c6d2', 251], ['#1d2730', 235]] ]
let s:p.replace.right = [ [['#0b1822', 233], ['#ef675c', 203], 'bold'], [['#d2e0ec', 254], ['#313c45', 237]] ]

let s:p.command.left = [ [['#0b1822', 233], ['#dece49', 185], 'bold'], [['#d2e0ec', 254], ['#313c45', 237]] ]
let s:p.command.middle = [ [['#b9c6d2', 251], ['#1d2730', 235]] ]
let s:p.command.right = [ [['#0b1822', 233], ['#dece49', 185], 'bold'], [['#d2e0ec', 254], ['#313c45', 237]] ]

let s:p.terminal.left = [ [['#0b1822', 233], ['#18cfdb', 44], 'bold'], [['#d2e0ec', 254], ['#313c45', 237]] ]
let s:p.terminal.middle = [ [['#b9c6d2', 251], ['#1d2730', 235]] ]
let s:p.terminal.right = [ [['#0b1822', 233], ['#18cfdb', 44], 'bold'], [['#d2e0ec', 254], ['#313c45', 237]] ]

let s:p.normal.error = [ [['#0b1822', 233], ['#ef675c', 203], 'bold'] ]
let s:p.normal.warning = [ [['#0b1822', 233], ['#dece49', 185], 'bold'] ]

let s:p.inactive.left = [ [['#76828d', 244], ['#1d2730', 235]], [['#76828d', 244], ['#1d2730', 235]] ]
let s:p.inactive.middle = [ [['#76828d', 244], ['#1d2730', 235]] ]
let s:p.inactive.right = [ [['#76828d', 244], ['#1d2730', 235]], [['#76828d', 244], ['#1d2730', 235]] ]

let s:p.tabline.left = [ [['#99a6b1', 248], ['#313c45', 237]] ]
let s:p.tabline.tabsel = [ [['#0b1822', 233], ['#77bcff', 111], 'bold'] ]
let s:p.tabline.middle = [ [['#76828d', 244], ['#1d2730', 235]] ]
let s:p.tabline.right = [ [['#99a6b1', 248], ['#313c45', 237]] ]

let g:lightline#colorscheme#bottega#palette = lightline#colorscheme#flatten(s:p)
