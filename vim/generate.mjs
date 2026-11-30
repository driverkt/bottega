#!/usr/bin/env node
// Generate Vim colorschemes (vim/colors/*.vim) from the Neovim ones.
//
// The Neovim files in ../nvim/colors/ are the source of truth. This reads their
// palette and their core-UI and classic-syntax highlight groups and re-emits
// them as Vim `:highlight` commands, with 256-color (cterm) fallbacks. Treesitter,
// LSP and Neovim-only plugin groups are skipped; Vim-plugin groups come from
// extras.in ({color} and {color_t} placeholders are filled from the palette).
//
// Usage: node generate.mjs ../nvim/colors/<theme>.lua
import fs from "node:fs";
import path from "node:path";
import { config, loadTheme, palette, write, usage } from "../tools/lib.mjs";

const HERE = path.dirname(new URL(import.meta.url).pathname);

// ---- xterm-256 nearest-color lookup (cube 16-231 and grayscale 232-255) ----
const XT = [];
const levels = [0, 95, 135, 175, 215, 255];
for (let i = 0; i < 216; i++)
  XT.push([16 + i, levels[Math.floor(i / 36)], levels[Math.floor(i / 6) % 6], levels[i % 6]]);
for (let i = 0; i < 24; i++) { const v = 8 + 10 * i; XT.push([232 + i, v, v, v]); }

function toCterm(hex) {
  const [r, g, b] = [1, 3, 5].map((i) => parseInt(hex.slice(i, i + 2), 16));
  let best = null, bestD = Infinity;
  for (const [k, R, G, B] of XT) {
    const d = (R - r) ** 2 + (G - g) ** 2 + (B - b) ** 2;
    if (d < bestD) { bestD = d; best = k; }
  }
  return best;
}

const ATTRS = ["bold", "italic", "underline", "undercurl", "strikethrough", "reverse"];

function emit(group, opts, pal) {
  const link = /^\s*link\s*=\s*"([^"]+)"\s*$/.exec(opts);
  if (link) return `hi! link ${group} ${link[1]}`;
  const kv = {};
  for (const [, k, v] of opts.matchAll(/(\w+)\s*=\s*([\w."#]+)/g)) kv[k] = v;
  const val = (k) => {
    const v = kv[k];
    if (v === undefined) return null;
    return v.startsWith("c.") ? pal[v.slice(2)] : v.replace(/^"+|"+$/g, "");
  };
  const parts = [];
  const attrs = ATTRS.filter((x) => kv[x] === "true");
  for (const [key, g, ct] of [["fg", "guifg", "ctermfg"], ["bg", "guibg", "ctermbg"]]) {
    const v = val(key);
    if (v === null) continue;
    parts.push(`${g}=${v}`, `${ct}=${v === "NONE" ? "NONE" : toCterm(v)}`);
  }
  const sp = val("sp");
  if (sp) parts.push(`guisp=${sp}`);
  // cterm has no undercurl; fall back to underline
  const cattrs = [...new Set(attrs.map((x) => (x === "undercurl" ? "underline" : x)))];
  parts.push(`gui=${attrs.join(",") || "NONE"}`, `cterm=${cattrs.join(",") || "NONE"}`);
  return `hi ${group} ` + parts.join(" ");
}

function build(theme) {
  const text = theme.text;
  const pal = palette(text, { none: true });
  const core = text.split("-- Treesitter (@-prefixed")[0];
  const classic = text.split("-- Classic/legacy syntax groups")[1].split("-- aerial.nvim")[0];
  const lines = [];
  for (const chunk of [core, classic])
    for (const m of chunk.matchAll(/^hl\("([A-Za-z]\w*)",\s*\{(.*)\}\)\s*$/gm)) lines.push(emit(m[1], m[2], pal));
  const ansi = ["bg_highlight", "red", "green", "yellow", "blue", "magenta", "cyan", "fg",
                "fg_dim", "red_bright", "green_bright", "yellow_bright", "blue_bright",
                "magenta_bright", "cyan_bright", "fg_bright"].map((k) => pal[k]);
  const ctx = {};
  for (const [k, v] of Object.entries(pal)) if (v !== "NONE") ctx[k] = v;
  for (const [k, v] of Object.entries({ ...ctx })) if (v.startsWith("#")) ctx[`${k}_t`] = toCterm(v);
  const extras = fs.readFileSync(path.join(HERE, "extras.in"), "utf8")
    .replace(/\{(\w+)\}/g, (_, k) => { if (!(k in ctx)) throw new Error(`extras.in: unknown color {${k}}`); return ctx[k]; });
  const header = `" ${config.name}${theme.variant ? ` (${theme.variant})` : ""} -- Vim colorscheme
" GENERATED from nvim/colors/${theme.base}.lua by vim/generate.mjs -- edit that, not this.
" Install: copy to ~/.vim/colors/ then:  :colorscheme ${theme.base}
" For true color put \`set termguicolors\` in your vimrc (cterm fallbacks are
" provided for 256-color terminals). Palette: see ../../palette.yml.

hi clear
if exists("syntax_on")
  syntax reset
endif
set background=dark
let g:colors_name = "${theme.base}"

let g:terminal_ansi_colors = [${ansi.map((x) => `'${x}'`).join(", ")}]

`;
  write(path.join(HERE, "colors", `${theme.base}.vim`), header + lines.join("\n") + "\n" + extras);
  writeLightline(theme, pal);
  return lines.length;
}

// ---- lightline colorscheme (autoload/lightline/colorscheme/<name>.vim) ----
// Lightline needs a legal autoload name, so hyphens become underscores
// (set g:lightline.colorscheme to that name).
function writeLightline(theme, pal) {
  const name = theme.base.replace(/-/g, "_");
  // lightline's pre-flatten format: [[guifg, ctermfg], [guibg, ctermbg], attr]
  const e = (fg, bg, attr) => `[['${pal[fg]}', ${toCterm(pal[fg])}], ['${pal[bg]}', ${toCterm(pal[bg])}]${attr ? `, '${attr}'` : ""}]`;
  const mode = (key, accent) => [
    `let s:p.${key}.left = [ ${e("bg", accent, "bold")}, ${e("fg_bright", "bg_elevated")} ]`,
    `let s:p.${key}.middle = [ ${e("fg", "bg_highlight")} ]`,
    `let s:p.${key}.right = [ ${e("bg", accent, "bold")}, ${e("fg_bright", "bg_elevated")} ]`,
  ].join("\n");
  const modes = [["normal", "blue"], ["insert", "green"], ["visual", "magenta"], ["replace", "red"], ["command", "yellow"], ["terminal", "cyan"]];
  const text = `" ${config.name}${theme.variant ? ` (${theme.variant})` : ""} -- lightline colorscheme
" GENERATED from nvim/colors/${theme.base}.lua by vim/generate.mjs -- edit that, not this.
" Use:  let g:lightline = { 'colorscheme': '${name}' }
" (put it in your vimrc before the theme loads; run :call lightline#colorscheme() to refresh)

let s:p = {'normal': {}, 'insert': {}, 'visual': {}, 'replace': {}, 'command': {}, 'terminal': {}, 'inactive': {}, 'tabline': {}}

${modes.map(([k, a]) => mode(k, a)).join("\n\n")}

let s:p.normal.error = [ ${e("bg", "red", "bold")} ]
let s:p.normal.warning = [ ${e("bg", "yellow", "bold")} ]

let s:p.inactive.left = [ ${e("fg_dim", "bg_highlight")}, ${e("fg_dim", "bg_highlight")} ]
let s:p.inactive.middle = [ ${e("fg_dim", "bg_highlight")} ]
let s:p.inactive.right = [ ${e("fg_dim", "bg_highlight")}, ${e("fg_dim", "bg_highlight")} ]

let s:p.tabline.left = [ ${e("fg_muted", "bg_elevated")} ]
let s:p.tabline.tabsel = [ ${e("bg", "blue", "bold")} ]
let s:p.tabline.middle = [ ${e("fg_dim", "bg_highlight")} ]
let s:p.tabline.right = [ ${e("fg_muted", "bg_elevated")} ]

let g:lightline#colorscheme#${name}#palette = lightline#colorscheme#flatten(s:p)
`;
  write(path.join(HERE, "autoload", "lightline", "colorscheme", `${name}.vim`), text);
}

const file = process.argv[2];
if (!file) usage("usage: generate.mjs <nvim/colors/x.lua>");
console.log(build(loadTheme(file)), "groups");
