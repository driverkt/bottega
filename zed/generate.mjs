#!/usr/bin/env node
// Generate the Zed theme from the Neovim palette (same role assignments as vscode/generate.mjs).
// Usage: node generate.mjs ../nvim/colors/<theme>.lua
import path from "node:path";
import { config, loadTheme, palette, a, json, write, usage } from "../tools/lib.mjs";

const HERE = path.dirname(new URL(import.meta.url).pathname);

function zed(theme, c) {
    const [bg, bgh, bge, bd] = [c["bg"], c["bg_highlight"], c["bg_elevated"], c["border"]];
    const [fg, fgb, fgm, fgd] = [c["fg"], c["fg_bright"], c["fg_muted"], c["fg_dim"]];
    const s = (color, style = null, weight = null) => ({ color, font_style: style, font_weight: weight });
    const syn = {
        "attribute": s(c["magenta"]), "boolean": s(c["magenta"], null, 700),
        "comment": s(fgd, "italic"), "comment.doc": s(fgd, "italic"),
        "constant": s(c["yellow"]), "constructor": s(c["cyan"], null, 700),
        "embedded": s(fg), "emphasis": s(fg, "italic"), "emphasis.strong": s(fgb, null, 700),
        "enum": s(c["cyan"]), "function": s(c["blue"]), "hint": s(fgd, "italic"),
        "keyword": s(c["blue"], "italic"), "label": s(c["cyan"]), "link_text": s(c["blue"]),
        "link_uri": s(c["cyan"]), "number": s(c["yellow"]), "operator": s(fgm),
        "predictive": s(fgd, "italic"), "preproc": s(c["magenta"]), "primary": s(fg),
        "property": s(c["orange"]), "punctuation": s(fgm), "punctuation.bracket": s(fgm),
        "punctuation.delimiter": s(fgm), "punctuation.list_marker": s(c["orange"]),
        "punctuation.special": s(c["magenta"]), "string": s(c["green"]),
        "string.escape": s(c["magenta"]), "string.regex": s(c["red"]),
        "string.special": s(c["magenta"]), "string.special.symbol": s(c["cyan"]),
        "tag": s(c["blue"]), "text.literal": s(c["yellow"]), "title": s(c["blue"], null, 700),
        "type": s(c["cyan"]), "variable": s(fg), "variable.special": s(c["red"], "italic"),
        "variable.member": s(c["orange"]), "variant": s(c["yellow"]),
    }
    const t = {
        "background": bg, "border": bd, "border.variant": bgh, "border.focused": c["blue"],
        "border.selected": c["blue"], "border.transparent": "#00000000", "border.disabled": bgh,
        "elevated_surface.background": bge, "surface.background": bgh,
        "element.background": bge, "element.hover": bgh, "element.active": bd,
        "element.selected": bd, "element.disabled": bgh,
        "drop_target.background": a(c["blue"], 0x33),
        "ghost_element.background": "#00000000", "ghost_element.hover": bgh,
        "ghost_element.active": bge, "ghost_element.selected": bge, "ghost_element.disabled": bgh,
        "text": fg, "text.muted": fgm, "text.placeholder": fgd, "text.disabled": fgd,
        "text.accent": c["blue"], "icon": fgm, "icon.muted": fgd, "icon.disabled": fgd,
        "icon.placeholder": fgd, "icon.accent": c["blue"],
        "status_bar.background": bgh, "title_bar.background": bg,
        "title_bar.inactive_background": bg, "toolbar.background": bg,
        "tab_bar.background": bgh, "tab.inactive_background": bgh, "tab.active_background": bg,
        "search.match_background": a(c["yellow"], 0x55),
        "panel.background": bg, "panel.focused_border": c["blue"], "pane.focused_border": null,
        "scrollbar.thumb.background": a(bd, 0x66), "scrollbar.thumb.hover_background": a(bd, 0x99),
        "scrollbar.thumb.border": "#00000000", "scrollbar.track.background": "#00000000",
        "scrollbar.track.border": bgh,
        "editor.foreground": fg, "editor.background": bg, "editor.gutter.background": bg,
        "editor.subheader.background": bgh, "editor.active_line.background": a(bgh, 0xbf),
        "editor.highlighted_line.background": bgh, "editor.line_number": fgd,
        "editor.active_line_number": fgb, "editor.invisible": bd, "editor.wrap_guide": bgh,
        "editor.active_wrap_guide": bd,
        "editor.document_highlight.read_background": a(bge, 0xaa),
        "editor.document_highlight.write_background": a(bge, 0xff),
        "terminal.background": bg, "terminal.foreground": fg, "terminal.bright_foreground": fgb,
        "terminal.dim_foreground": fgd,
        "terminal.ansi.black": bgh, "terminal.ansi.red": c["red"], "terminal.ansi.green": c["green"],
        "terminal.ansi.yellow": c["yellow"], "terminal.ansi.blue": c["blue"],
        "terminal.ansi.magenta": c["magenta"], "terminal.ansi.cyan": c["cyan"], "terminal.ansi.white": fg,
        "terminal.ansi.bright_black": fgd, "terminal.ansi.bright_red": c["red_bright"],
        "terminal.ansi.bright_green": c["green_bright"], "terminal.ansi.bright_yellow": c["yellow_bright"],
        "terminal.ansi.bright_blue": c["blue_bright"], "terminal.ansi.bright_magenta": c["magenta_bright"],
        "terminal.ansi.bright_cyan": c["cyan_bright"], "terminal.ansi.bright_white": fgb,
        "link_text.hover": c["cyan_bright"],
    }
    for (const [k, col] of [["conflict", "orange"], ["created", "green"], ["deleted", "red"], ["error", "red"],
                            ["hint", "blue"], ["info", "cyan"], ["modified", "yellow"], ["renamed", "cyan"],
                            ["success", "green"], ["warning", "yellow"]]) {
        t[k] = c[col]; t[k + ".background"] = a(c[col], 0x22); t[k + ".border"] = a(c[col], 0x66);
    }
    t["hidden"] = fgd; t["ignored"] = fgd; t["predictive"] = fgd; t["unreachable"] = fgd;
    t["pane.focused_border"] = c["blue"];
    const ring = ["blue", "red", "orange", "yellow", "green", "cyan", "magenta"];
    t["players"] = ring.map((n) => ({ cursor: c[n], background: c[n], selection: a(c[n], 0x3d) }));
    t["syntax"] = syn;
    return { "$schema": "https://zed.dev/schema/themes/v0.2.0.json", name: theme.title,
             author: config.author, themes: [{ name: theme.title, appearance: "dark", style: t }] };
}

const file = process.argv[2];
if (!file) usage("usage: generate.mjs <nvim/colors/x.lua>");
const theme = loadTheme(file);
write(path.join(HERE, `${theme.base}.json`), json(zed(theme, palette(theme.text))));
