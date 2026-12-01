#!/usr/bin/env node
// Generate the VS Code theme and extension manifest from the Neovim palette.
//
// Source of truth for colors: nvim/colors/<theme>.lua (the `local c` table).
// Role assignments mirror the Neovim treesitter theme:
//   blue=keywords(italic)+functions  cyan=types  orange=parameters+fields  yellow=numbers/constants
//   green=strings  magenta=builtin types/attributes/booleans
//   red=return/throw/operator keywords, this/self, regex  muted=punctuation
//
// Usage: node generate.mjs theme ../nvim/colors/<theme>.lua
//        node generate.mjs package
import fs from "node:fs";
import path from "node:path";
import { ROOT, config, loadTheme, palette, a, json, write, usage } from "../tools/lib.mjs";

const HERE = path.dirname(new URL(import.meta.url).pathname);

function vscode(theme, c) {
    const [bg, bgh, bge, bd] = [c["bg"], c["bg_highlight"], c["bg_elevated"], c["border"]];
    const [fg, fgb, fgm, fgd] = [c["fg"], c["fg_bright"], c["fg_muted"], c["fg_dim"]];
    const ui = {
        "foreground": fg, "descriptionForeground": fgm, "errorForeground": c["red"],
        "focusBorder": a(c["blue"], 0x99), "widget.shadow": a("#000000", 0x66),
        "selection.background": a(c["blue"], 0x66), "icon.foreground": fgm,
        "editor.background": bg, "editor.foreground": fg,
        "editorLineNumber.foreground": fgd, "editorLineNumber.activeForeground": fgb,
        "editorCursor.foreground": fgb,
        "editor.lineHighlightBackground": bgh, "editor.lineHighlightBorder": "#00000000",
        "editor.selectionBackground": a(c["blue"], 0x55),
        "editor.inactiveSelectionBackground": a(c["blue"], 0x33),
        "editor.selectionHighlightBackground": a(c["blue"], 0x33),
        "editor.wordHighlightBackground": a(bge, 0xaa),
        "editor.wordHighlightStrongBackground": a(bge, 0xff),
        "editor.findMatchBackground": a(c["orange"], 0x88),
        "editor.findMatchHighlightBackground": a(c["yellow"], 0x44),
        "editor.hoverHighlightBackground": a(bge, 0x88),
        "editorBracketMatch.background": a(c["orange"], 0x33),
        "editorBracketMatch.border": c["orange"],
        "editorIndentGuide.background1": bgh, "editorIndentGuide.activeBackground1": bd,
        "editorWhitespace.foreground": bd, "editorRuler.foreground": bgh,
        "editorLink.activeForeground": c["cyan"],
        "editorBracketHighlight.foreground1": c["red"], "editorBracketHighlight.foreground2": c["orange"],
        "editorBracketHighlight.foreground3": c["yellow"], "editorBracketHighlight.foreground4": c["green"],
        "editorBracketHighlight.foreground5": c["cyan"], "editorBracketHighlight.foreground6": c["blue"],
        "editorBracketHighlight.unexpectedBracket.foreground": c["red"],
        "editorError.foreground": c["red"], "editorWarning.foreground": c["yellow"],
        "editorInfo.foreground": c["cyan"], "editorHint.foreground": c["blue"],
        "editorGutter.background": bg, "editorGutter.addedBackground": c["green"],
        "editorGutter.modifiedBackground": c["yellow"], "editorGutter.deletedBackground": c["red"],
        "editorWidget.background": bge, "editorWidget.border": bd,
        "editorSuggestWidget.background": bge, "editorSuggestWidget.border": bd,
        "editorSuggestWidget.selectedBackground": bgh,
        "editorSuggestWidget.highlightForeground": c["yellow"],
        "editorHoverWidget.background": bge, "editorHoverWidget.border": bd,
        "peekView.border": c["blue"], "peekViewEditor.background": bgh,
        "peekViewResult.background": bge, "peekViewTitle.background": bge,
        "peekViewResult.selectionBackground": bgh,
        "diffEditor.insertedTextBackground": a(c["green"], 0x22),
        "diffEditor.removedTextBackground": a(c["red"], 0x22),
        "gitDecoration.addedResourceForeground": c["green"],
        "gitDecoration.modifiedResourceForeground": c["yellow"],
        "gitDecoration.deletedResourceForeground": c["red"],
        "gitDecoration.untrackedResourceForeground": c["cyan"],
        "gitDecoration.ignoredResourceForeground": fgd,
        "gitDecoration.conflictingResourceForeground": c["orange"],
        "sideBar.background": bg, "sideBar.foreground": fgm, "sideBar.border": bgh,
        "sideBarTitle.foreground": fgb, "sideBarSectionHeader.background": bgh,
        "activityBar.background": bg, "activityBar.foreground": fgb,
        "activityBar.inactiveForeground": fgd, "activityBar.border": bgh,
        "activityBarBadge.background": c["blue"], "activityBarBadge.foreground": bg,
        "titleBar.activeBackground": bg, "titleBar.activeForeground": fgm,
        "titleBar.inactiveBackground": bg, "titleBar.inactiveForeground": fgd, "titleBar.border": bgh,
        "statusBar.background": bgh, "statusBar.foreground": fgm, "statusBar.border": bgh,
        "statusBar.noFolderBackground": bgh, "statusBar.debuggingBackground": c["orange"],
        "statusBar.debuggingForeground": bg,
        "tab.activeBackground": bg, "tab.activeForeground": fgb,
        "tab.inactiveBackground": bgh, "tab.inactiveForeground": fgd,
        "tab.border": bg, "tab.activeBorderTop": c["blue"], "editorGroupHeader.tabsBackground": bgh,
        "editorGroup.border": bgh,
        "panel.background": bg, "panel.border": bgh,
        "panelTitle.activeForeground": fgb, "panelTitle.inactiveForeground": fgd,
        "panelTitle.activeBorder": c["blue"],
        "list.activeSelectionBackground": bge, "list.activeSelectionForeground": fgb,
        "list.inactiveSelectionBackground": bgh, "list.hoverBackground": bgh,
        "list.highlightForeground": c["yellow"], "list.focusBackground": bge,
        "tree.indentGuidesStroke": bd,
        "input.background": bgh, "input.border": bd, "input.foreground": fg,
        "input.placeholderForeground": fgd, "inputOption.activeBorder": c["blue"],
        "inputValidation.errorBorder": c["red"], "inputValidation.warningBorder": c["yellow"],
        "inputValidation.infoBorder": c["cyan"],
        "dropdown.background": bge, "dropdown.border": bd, "dropdown.foreground": fg,
        "button.background": c["blue"], "button.foreground": bg, "button.hoverBackground": c["blue_bright"],
        "button.secondaryBackground": bge, "button.secondaryForeground": fg,
        "badge.background": c["blue"], "badge.foreground": bg,
        "progressBar.background": c["blue"],
        "scrollbarSlider.background": a(bd, 0x66), "scrollbarSlider.hoverBackground": a(bd, 0x99),
        "scrollbarSlider.activeBackground": a(bd, 0xcc),
        "minimap.background": bg, "minimap.selectionHighlight": c["blue"],
        "minimap.errorHighlight": c["red"], "minimap.warningHighlight": c["yellow"],
        "minimapGutter.addedBackground": c["green"], "minimapGutter.modifiedBackground": c["yellow"],
        "minimapGutter.deletedBackground": c["red"],
        "menu.background": bge, "menu.foreground": fg, "menu.selectionBackground": bgh,
        "menu.border": bd, "menu.separatorBackground": bd,
        "notifications.background": bge, "notifications.border": bd,
        "notificationCenterHeader.background": bgh,
        "breadcrumb.foreground": fgd, "breadcrumb.focusForeground": fgb,
        "breadcrumb.activeSelectionForeground": fgb, "breadcrumbPicker.background": bge,
        "textLink.foreground": c["cyan"], "textLink.activeForeground": c["cyan_bright"],
        "textCodeBlock.background": bgh, "textBlockQuote.background": bgh, "textBlockQuote.border": bd,
        "textPreformat.foreground": c["yellow"],
        "terminal.background": bg, "terminal.foreground": fg, "terminal.selectionBackground": a(c["blue"], 0x55),
        "terminalCursor.foreground": fgb,
        "terminal.ansiBlack": bgh, "terminal.ansiRed": c["red"], "terminal.ansiGreen": c["green"],
        "terminal.ansiYellow": c["yellow"], "terminal.ansiBlue": c["blue"],
        "terminal.ansiMagenta": c["magenta"], "terminal.ansiCyan": c["cyan"], "terminal.ansiWhite": fg,
        "terminal.ansiBrightBlack": fgd, "terminal.ansiBrightRed": c["red_bright"],
        "terminal.ansiBrightGreen": c["green_bright"], "terminal.ansiBrightYellow": c["yellow_bright"],
        "terminal.ansiBrightBlue": c["blue_bright"], "terminal.ansiBrightMagenta": c["magenta_bright"],
        "terminal.ansiBrightCyan": c["cyan_bright"], "terminal.ansiBrightWhite": fgb,
    }
    const tc = (scope, fg, style) => {
        const s = {};
        if (fg) s.foreground = fg;
        if (style) s.fontStyle = style;
        return { scope, settings: s };
    };
    const tokens = [
        tc(["comment", "punctuation.definition.comment"], fgd, "italic"),
        tc(["comment.block.documentation", "comment.line.documentation"], fgd, "italic"),
        tc(["string", "string.quoted", "punctuation.definition.string"], c["green"]),
        // Shell arguments (e.g. the `vim` in `command -v vim`) are scoped string.unquoted.*;
        // color them like parameters (orange, as in the Neovim theme), not like real strings.
        tc(["string.unquoted.argument.shell"], c["orange"]),
        // Shell flags (-v, --color) join arguments in orange, as parameters do in Neovim.
        tc(["constant.other.option.shell", "constant.other.option.dash.shell"], c["orange"]),
        // Command names (curl, jq, git...) are function calls: blue, as in Neovim.
        tc(["entity.name.command.shell"], c["blue"]),
        // Test brackets [ ] / [[ ]] inherit the HTML attribute-name rule; keep them muted punctuation.
        tc(["entity.other.attribute-name.bracket.shell"], fgm),
        tc(["string.regexp"], c["red"]),
        tc(["constant.character.escape", "string.escape"], c["magenta"]),
        tc(["constant.numeric"], c["yellow"]),
        tc(["constant.language", "constant.language.boolean"], c["magenta"], "bold"),
        tc(["constant", "constant.other", "variable.other.constant", "support.constant"], c["yellow"]),
        tc(["keyword", "keyword.control", "keyword.control.conditional", "keyword.control.loop"], c["blue"], "italic"),
        // Python's grammar scopes if/for/while/await/return all as "flow"; most are blue in Neovim.
        tc(["keyword.control.flow.python"], c["blue"], "italic"),
        tc(["keyword.control.import", "keyword.control.export", "keyword.control.from",
            "keyword.control.default", "keyword.other.import", "keyword.control.at-rule.import"],
           c["blue"], "italic"),
        tc(["keyword.control.flow", "keyword.control.return", "keyword.control.exception",
            "keyword.control.throw", "keyword.control.catch", "keyword.operator.new",
            "keyword.control.trycatch", "keyword.control.try", "keyword.control.finally",
            "keyword.control.new", "keyword.control.as",
            "keyword.operator.logical.lua",
            "keyword.operator.expression", "keyword.operator.word", "keyword.operator.wordlike",
            "keyword.operator.logical.python", "keyword.operator.instanceof", "keyword.operator.typeof"],
           c["red"]),
        tc(["keyword.operator", "punctuation.separator.key-value", "storage.type.function.arrow"], fgm),
        tc(["storage", "storage.type", "storage.type.function", "storage.type.class"], c["blue"]),
        tc(["storage.modifier", "keyword.other.modifier"], c["blue"], "italic"),
        tc(["storage.type.primitive", "support.type.primitive", "storage.type.built-in",
            "keyword.type", "support.type.builtin", "support.type.python", "storage.type.numeric",
            "storage.type.string", "storage.type.boolean", "storage.type.error",
            "storage.type.local.java", "keyword.channel.go"], c["magenta"], "italic"),
        tc(["keyword.type.go"], c["blue"], "italic"),
        tc(["entity.name.type", "entity.name.class", "entity.other.inherited-class", "support.class",
            "support.type", "entity.name.type.class", "entity.name.type.interface",
            "entity.name.type.enum", "storage.type.java", "storage.type.generic.java",
            "meta.return-type"], c["cyan"]),
        // Package and import names are plain/muted, not types or modifiers.
        tc(["storage.modifier.package.java", "storage.modifier.import.java"], fg),
        tc(["entity.name.type.package.go", "meta.statement.import.python"], fgm),
        tc(["entity.name.function", "meta.function-call entity.name.function", "support.function",
            "meta.function-call.generic", "entity.name.function.member"], c["blue"]),
        tc(["support.function.builtin"], c["blue"], "bold"),
        tc(["entity.name.function.constructor", "meta.new-expression entity.name.type"], c["cyan"], "bold"),
        tc(["variable", "variable.other", "variable.other.readwrite"], fg),
        tc(["variable.parameter", "meta.parameters variable"], c["orange"], "italic"),
        tc(["variable.other.property", "variable.other.object.property", "support.variable.property",
            "meta.attribute.python", "entity.other.attribute.lua", "variable.other.enummember",
            "meta.object-literal.key", "variable.object.property", "entity.name.variable.field"], c["orange"]),
        tc(["variable.parameter.function.language.special.self.python"], c["red"], "italic"),
        tc(["variable.language", "variable.language.this", "variable.language.self",
            "variable.language.super"], c["red"], "italic"),
        tc(["entity.name.namespace", "entity.name.module", "entity.name.package", "support.module"],
           fgm, "italic"),
        tc(["meta.decorator", "meta.annotation", "entity.name.function.decorator",
            "storage.type.annotation", "punctuation.decorator", "punctuation.definition.decorator",
            "punctuation.definition.annotation", "meta.attribute.rust", "meta.decorator meta.function-call entity.name.function",
            "entity.name.function.macro.rust", "entity.name.type.option.rust",
            "entity.name.type.result.rust", "entity.name.type.lifetime.rust",
            "string.regexp keyword.other", "constant.character.entity"], c["magenta"]),
        // Lua LuaCATS doc tags are comment text, as in Neovim.
        tc(["comment.line.double-dash.documentation.lua storage.type.annotation.lua",
            "comment.line.double-dash.documentation.lua entity.name.variable.lua",
            "comment.line.double-dash.documentation.lua support.type.lua"], fgd, "italic"),
        // <!DOCTYPE html>: both words are "builtin tag" (yellow), as in Neovim. URLs are cyan.
        tc(["meta.tag.metadata.doctype entity.name.tag",
            "meta.tag.metadata.doctype entity.other.attribute-name"], c["yellow"]),
        tc(["meta.attribute.href.html string.quoted.double.html", "meta.attribute.src.html string.quoted.double.html",
            "meta.attribute.href.html string.quoted.single.html", "meta.attribute.src.html string.quoted.single.html"], c["cyan"]),
        tc(["storage.type.string.python"], c["green"]),
        tc(["new.expr meta.function-call entity.name.function"], c["cyan"]),
        tc(["punctuation", "meta.brace", "punctuation.separator", "punctuation.terminator"], fgm),
        tc(["punctuation.section.embedded", "punctuation.definition.template-expression"], c["magenta"]),
        tc(["entity.name.tag"], c["blue"]),
        tc(["punctuation.definition.tag"], fgm),
        tc(["entity.other.attribute-name"], c["orange"]),
        tc(["support.type.property-name.css", "support.type.property-name", "meta.property-name"], c["orange"]),
        tc(["support.constant.property-value", "meta.property-value"], c["yellow"]),
        tc(["entity.other.attribute-name.class.css", "entity.other.attribute-name.id.css",
            "entity.name.tag.css"], c["cyan"]),
        tc(["markup.heading.1", "heading.1.markdown entity.name"], c["red"], "bold"),
        tc(["markup.heading.2", "heading.2.markdown entity.name"], c["orange"], "bold"),
        tc(["markup.heading.3", "heading.3.markdown entity.name"], c["yellow"], "bold"),
        tc(["markup.heading.4", "heading.4.markdown entity.name"], c["green"], "bold"),
        tc(["markup.heading.5", "heading.5.markdown entity.name"], c["cyan"], "bold"),
        tc(["markup.heading.6", "heading.6.markdown entity.name", "markup.heading", "entity.name.section"],
           c["blue"], "bold"),
        tc(["markup.bold"], fgb, "bold"), tc(["markup.italic"], fg, "italic"),
        tc(["markup.strikethrough"], fgd, "strikethrough"),
        tc(["markup.inline.raw", "markup.fenced_code", "markup.raw"], c["yellow"]),
        tc(["markup.underline.link", "string.other.link.destination"], c["cyan"], "underline"),
        tc(["string.other.link.title", "constant.other.reference.link"], c["blue"]),
        tc(["markup.quote", "punctuation.definition.quote"], fgd, "italic"),
        tc(["markup.list punctuation.definition.list", "beginning.punctuation.definition.list"], c["orange"]),
        tc(["markup.inserted", "meta.diff.header.to-file"], c["green"]),
        tc(["markup.deleted", "meta.diff.header.from-file"], c["red"]),
        tc(["markup.changed"], c["yellow"]),
        // Config-file keys (JSON/YAML/TOML) are properties: orange, as in Neovim and Zed.
        tc(["support.type.property-name.json", "entity.name.tag.yaml",
            "support.type.property-name.toml", "support.type.property-name.table.toml",
            "support.type.property-name.array.toml", "entity.other.attribute-name.table.toml",
            "entity.other.attribute-name.table.array.toml"], c["orange"]),
        // C, C++, Objective-C, Swift, Rust: aligned with Neovim's Treesitter colors.
        tc(["entity.name.function.preprocessor"], c["magenta"]),
        tc(["constant.other.placeholder"], c["green"]),
        tc(["keyword.other.unit.hexadecimal", "keyword.other.unit.octal", "keyword.other.unit.binary",
            "keyword.other.unit.suffix"], c["yellow"]),
        tc(["keyword.operator.noexcept"], c["red"]),
        tc(["keyword.operator.cast"], c["blue"], "italic"),
        tc(["entity.name.scope-resolution"], fgm, "italic"),
        tc(["variable.other.enummember.cpp"], c["yellow"]),
        tc(["keyword.other.property.attribute"], c["yellow"]),
        tc(["storage.type.id.objc"], c["magenta"], "italic"),
        tc(["storage.modifier.attribute.swift", "punctuation.definition.attribute.swift"], c["magenta"]),
        tc(["keyword.other.platform"], fg),
        tc(["variable.language.generic-parameter.swift"], c["cyan"]),
        tc(["variable.language.closure-parameter.swift"], fg),
        tc(["meta.embedded.line.swift"], fg),
        tc(["keyword.other.crate.rust"], fgm, "italic"),
        tc(["invalid", "invalid.illegal"], c["red"], "bold"),
        tc(["invalid.deprecated"], fgd, "strikethrough"),
    ]
    // Mirrors the Neovim LSP groups (nvim/colors/*.lua, "LSP semantic tokens"): same colors,
    // same modifiers. Keep the two in step.
    const sem = {
        "namespace": {"foreground": fgm, "italic": true},
        "class": c["cyan"], "enum": c["cyan"], "interface": c["cyan"], "struct": c["cyan"],
        "type": c["cyan"], "typeParameter": {"foreground": c["cyan"], "bold": true},
        "type.defaultLibrary": {"foreground": c["magenta"], "italic": true},
        "function": c["blue"], "method": c["blue"], "macro": c["magenta"],
        "function.defaultLibrary": {"foreground": c["blue"], "bold": true},
        "method.defaultLibrary": {"foreground": c["blue"], "bold": true},
        "variable": fg, "parameter": {"foreground": c["orange"], "italic": true},
        "property": c["orange"], "enumMember": c["yellow"], "decorator": c["magenta"],
        // Read-only symbols are italic; Go and Java constants (gopls, jdtls) are also yellow.
        // Not global: tsserver marks every `const` local read-only.
        "*.readonly": {"italic": true},
        "variable.readonly:go": {"foreground": c["yellow"], "italic": true},
        "variable.readonly:java": {"foreground": c["yellow"], "italic": true},
        "property.readonly:java": {"foreground": c["yellow"], "italic": true},
        "variable.constant": c["yellow"],
        "*.deprecated": {"foreground": fgd, "strikethrough": true},
        "keyword": c["blue"], "string": c["green"], "number": c["yellow"],
        "regexp": c["red"], "comment": {"foreground": fgd, "italic": true},
        "selfParameter": {"foreground": c["red"], "italic": true},
        "variable.defaultLibrary": {"foreground": c["red"], "italic": true},
    }
    return { "$schema": "vscode://schemas/color-theme", name: theme.title, type: "dark",
             semanticHighlighting: true, colors: ui, tokenColors: tokens, semanticTokenColors: sem };
}

function manifest() {
  const v = config.vscode, dir = path.join(ROOT, "nvim/colors");
  const themes = fs.readdirSync(dir).filter((f) => f.endsWith(".lua")).sort().map((f) => loadTheme(path.join(dir, f)));
  return {
    name: v.name, displayName: v.displayName, version: "0.1.0", description: v.description,
    publisher: v.publisher, engines: { vscode: "^1.80.0" }, categories: ["Themes"], license: "MIT",
    contributes: { themes: themes.map((t) => ({ label: t.title, uiTheme: "vs-dark", path: `./${t.base}.json` })) },
  };
}

const [mode, file] = process.argv.slice(2);
if (mode === "theme" && file) {
  const theme = loadTheme(file);
  write(path.join(HERE, `${theme.base}.json`), json(vscode(theme, palette(theme.text))));
} else if (mode === "package") {
  write(path.join(HERE, "package.json"), json(manifest()));
} else usage("usage: generate.mjs theme <nvim/colors/x.lua> | package");
