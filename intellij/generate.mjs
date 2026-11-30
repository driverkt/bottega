#!/usr/bin/env node
// Generate the IntelliJ color scheme (.icls) from the Neovim palette.
// Usage: node generate.mjs ../nvim/colors/<theme>.lua
import path from "node:path";
import { loadTheme, palette, write, usage } from "../tools/lib.mjs";

const HERE = path.dirname(new URL(import.meta.url).pathname);
const h = (x) => x.replace(/^#+/, "").toUpperCase();

function intellij(theme, c) {
    const [fg, fgb, fgm, fgd] = [c["fg"], c["fg_bright"], c["fg_muted"], c["fg_dim"]];
    const [bg, bgh, bge, bd] = [c["bg"], c["bg_highlight"], c["bg_elevated"], c["border"]];
    const colors = {
        "CARET_COLOR": fgb, "CARET_ROW_COLOR": bgh, "LINE_NUMBERS_COLOR": fgd,
        "LINE_NUMBER_ON_CARET_ROW_COLOR": fgb, "SELECTION_BACKGROUND": bge, "SELECTION_FOREGROUND": fgb,
        "GUTTER_BACKGROUND": bg, "INDENT_GUIDE": bgh, "SELECTED_INDENT_GUIDE": bd,
        "WHITESPACES": bd, "RIGHT_MARGIN_COLOR": bgh, "METHOD_SEPARATORS_COLOR": bgh,
        "ADDED_LINES_COLOR": c["green"], "MODIFIED_LINES_COLOR": c["yellow"],
        "DELETED_LINES_COLOR": c["red"], "TEARLINE_COLOR": bd, "READONLY_FRAGMENT_BACKGROUND": bgh,
        "DOCUMENTATION_COLOR": bge,
    }
    // (name, fg, bg, font_type 0/1 bold/2 italic/3 both, effect, effect_color)
    const A = [];
    const at = (name, fg = null, bgc = null, ft = 0, eff = null, effc = null) => { A.push([name, fg, bgc, ft, eff, effc]); };
    at("TEXT", fg, bg)
    at("DEFAULT_IDENTIFIER", fg); at("DEFAULT_LOCAL_VARIABLE", fg); at("DEFAULT_GLOBAL_VARIABLE", fg)
    at("DEFAULT_PARAMETER", c["orange"], null, 2); at("PARAMETER_ATTRIBUTES", c["orange"], null, 2)
    at("LOCAL_VARIABLE_ATTRIBUTES", fg)
    at("DEFAULT_INSTANCE_FIELD", c["orange"]); at("DEFAULT_STATIC_FIELD", c["orange"], null, 2)
    at("INSTANCE_FIELD_ATTRIBUTES", c["orange"]); at("STATIC_FIELD_ATTRIBUTES", c["orange"], null, 2)
    at("STATIC_FINAL_FIELD_ATTRIBUTES", c["yellow"], null, 2); at("DEFAULT_CONSTANT", c["yellow"])
    at("DEFAULT_KEYWORD", c["blue"], null, 2); at("JAVA_KEYWORD", c["blue"], null, 2)
    at("DEFAULT_STRING", c["green"]); at("JAVA_STRING", c["green"])
    at("DEFAULT_NUMBER", c["yellow"]); at("JAVA_NUMBER", c["yellow"])
    at("DEFAULT_VALID_STRING_ESCAPE", c["magenta"]); at("JAVA_VALID_STRING_ESCAPE", c["magenta"])
    at("DEFAULT_INVALID_STRING_ESCAPE", c["red"], null, 0, 2, c["red"])
    at("DEFAULT_LINE_COMMENT", fgd, null, 2); at("DEFAULT_BLOCK_COMMENT", fgd, null, 2)
    at("DEFAULT_DOC_COMMENT", fgd, null, 2); at("DEFAULT_DOC_COMMENT_TAG", fgm, null, 2)
    at("DEFAULT_DOC_COMMENT_TAG_VALUE", fgm, null, 2); at("JAVA_DOC_TAG", fgm, null, 2)
    at("JAVA_LINE_COMMENT", fgd, null, 2); at("JAVA_BLOCK_COMMENT", fgd, null, 2); at("JAVA_DOC_COMMENT", fgd, null, 2)
    at("DEFAULT_FUNCTION_DECLARATION", c["blue"]); at("DEFAULT_FUNCTION_CALL", c["blue"])
    at("DEFAULT_INSTANCE_METHOD", c["blue"]); at("DEFAULT_STATIC_METHOD", c["blue"], null, 2)
    at("METHOD_DECLARATION_ATTRIBUTES", c["blue"]); at("METHOD_CALL_ATTRIBUTES", c["blue"])
    at("STATIC_METHOD_ATTRIBUTES", c["blue"], null, 2)
    at("CONSTRUCTOR_DECLARATION_ATTRIBUTES", c["cyan"], null, 1); at("CONSTRUCTOR_CALL_ATTRIBUTES", c["cyan"], null, 1)
    at("DEFAULT_CLASS_NAME", c["cyan"]); at("CLASS_NAME_ATTRIBUTES", c["cyan"])
    at("DEFAULT_INTERFACE_NAME", c["cyan"]); at("INTERFACE_NAME_ATTRIBUTES", c["cyan"])
    at("ENUM_NAME_ATTRIBUTES", c["cyan"]); at("ABSTRACT_CLASS_NAME_ATTRIBUTES", c["cyan"], null, 2)
    at("TYPE_PARAMETER_NAME_ATTRIBUTES", c["cyan"]); at("ANONYMOUS_CLASS_NAME_ATTRIBUTES", c["cyan"])
    at("ENUM_CONST", c["yellow"]); at("DEFAULT_METADATA", c["magenta"]); at("ANNOTATION_NAME_ATTRIBUTES", c["magenta"])
    at("ANNOTATION_ATTRIBUTE_NAME_ATTRIBUTES", fgb)
    at("DEFAULT_OPERATION_SIGN", fgm); at("DEFAULT_PARENTHS", fgm); at("DEFAULT_BRACKETS", fgm)
    at("DEFAULT_BRACES", fgm); at("DEFAULT_COMMA", fgm); at("DEFAULT_DOT", fgm); at("DEFAULT_SEMICOLON", fgm)
    at("JSON.PROPERTY_KEY", c["orange"]); at("YAML_SCALAR_KEY", c["orange"]); at("TOML_KEY", c["orange"])
    at("DEFAULT_LABEL", c["cyan"]); at("DEFAULT_TAG", c["blue"]); at("DEFAULT_ATTRIBUTE", c["orange"])
    at("DEFAULT_ENTITY", c["magenta"])
    at("XML_TAG_NAME", c["blue"]); at("HTML_TAG_NAME", c["blue"]); at("XML_TAG", fgm); at("HTML_TAG", fgm)
    at("XML_ATTRIBUTE_NAME", c["orange"]); at("HTML_ATTRIBUTE_NAME", c["orange"])
    at("XML_ATTRIBUTE_VALUE", c["green"]); at("HTML_ATTRIBUTE_VALUE", c["green"])
    at("XML_TAG_DATA", fg); at("HTML_ENTITY_REFERENCE", c["magenta"]); at("XML_ENTITY_REFERENCE", c["magenta"])
    at("CSS.PROPERTY_NAME", c["orange"]); at("CSS.PROPERTY_VALUE", c["yellow"]); at("CSS.IDENT", c["cyan"])
    at("CSS.TAG_NAME", c["blue"]); at("CSS.URL", c["cyan"], null, 0, 1, c["cyan"]); at("CSS.COLOR", c["yellow"])
    at("CSS.NUMBER", c["yellow"]); at("CSS.FUNCTION", c["orange"]); at("CSS.STRING", c["green"])
    at("MARKDOWN_HEADER_LEVEL_1", c["red"], null, 1); at("MARKDOWN_HEADER_LEVEL_2", c["orange"], null, 1)
    at("MARKDOWN_HEADER_LEVEL_3", c["yellow"], null, 1); at("MARKDOWN_HEADER_LEVEL_4", c["green"], null, 1)
    at("MARKDOWN_HEADER_LEVEL_5", c["cyan"], null, 1); at("MARKDOWN_HEADER_LEVEL_6", c["blue"], null, 1)
    at("MARKDOWN_BOLD", fgb, null, 1); at("MARKDOWN_ITALIC", fg, null, 2)
    at("MARKDOWN_CODE_SPAN", c["yellow"], bgh); at("MARKDOWN_LINK_TEXT", c["blue"])
    at("MARKDOWN_EXPLICIT_LINK", c["cyan"]); at("MARKDOWN_LIST_MARKER", c["orange"])
    at("HYPERLINK_ATTRIBUTES", c["cyan"], null, 0, 1, c["cyan"])
    at("FOLLOWED_HYPERLINK_ATTRIBUTES", c["magenta"], null, 0, 1, c["magenta"])
    at("SEARCH_RESULT_ATTRIBUTES", bg, c["yellow"]); at("TEXT_SEARCH_RESULT_ATTRIBUTES", bg, c["yellow"])
    at("WRITE_SEARCH_RESULT_ATTRIBUTES", bg, c["orange"])
    at("IDENTIFIER_UNDER_CARET_ATTRIBUTES", null, bge); at("WRITE_IDENTIFIER_UNDER_CARET_ATTRIBUTES", null, bge)
    at("MATCHED_BRACE_ATTRIBUTES", c["orange"], null, 1, 1, c["orange"])
    at("UNMATCHED_BRACE_ATTRIBUTES", c["red"], null, 1)
    at("ERRORS_ATTRIBUTES", null, null, 0, 2, c["red"]); at("WARNING_ATTRIBUTES", null, null, 0, 2, c["yellow"])
    at("WEAK_WARNING_ATTRIBUTES", null, null, 0, 2, c["blue"]); at("INFO_ATTRIBUTES", null, null, 0, 2, c["cyan"])
    at("DEPRECATED_ATTRIBUTES", fgd, null, 0, 3, fgd); at("NOT_USED_ELEMENT_ATTRIBUTES", fgd)
    at("BAD_CHARACTER", c["red"], null, 1)
    at("TODO_DEFAULT_ATTRIBUTES", bg, c["yellow"], 1)
    at("CONSOLE_NORMAL_OUTPUT", fg); at("CONSOLE_ERROR_OUTPUT", c["red"])
    at("CONSOLE_USER_INPUT", c["green"]); at("LOG_ERROR_OUTPUT", c["red"])
    for (const [nm, col] of [["BLACK", bgh], ["RED", c["red"]], ["GREEN", c["green"]], ["YELLOW", c["yellow"]],
                             ["BLUE", c["blue"]], ["MAGENTA", c["magenta"]], ["CYAN", c["cyan"]], ["GRAY", fg],
                             ["DARKGRAY", fgd], ["RED_BRIGHT", c["red_bright"]], ["GREEN_BRIGHT", c["green_bright"]],
                             ["YELLOW_BRIGHT", c["yellow_bright"]], ["BLUE_BRIGHT", c["blue_bright"]],
                             ["MAGENTA_BRIGHT", c["magenta_bright"]], ["CYAN_BRIGHT", c["cyan_bright"]],
                             ["WHITE", fgb]]) {
        at(`CONSOLE_${nm}_OUTPUT`, col);
    }

    const title = theme.title;
    const out = [`<scheme name="${title}" version="142" parent_scheme="Darcula">`,
        '  <metaInfo><property name="created">generated</property>' +
        `<property name="ide">idea</property><property name="originalScheme">${title}</property></metaInfo>`,
        '  <colors>'];
    for (const [k, col] of Object.entries(colors)) out.push(`    <option name="${k}" value="${h(col)}" />`);
    out.push("  </colors>", "  <attributes>");
    for (const [name, f, b, ft, eff, effc] of A) {
        out.push(`    <option name="${name}">`);
        out.push("      <value>");
        if (f) out.push(`        <option name="FOREGROUND" value="${h(f)}" />`);
        if (b) out.push(`        <option name="BACKGROUND" value="${h(b)}" />`);
        if (ft) out.push(`        <option name="FONT_TYPE" value="${ft}" />`);
        if (eff) {
            out.push(`        <option name="EFFECT_COLOR" value="${h(effc)}" />`);
            out.push(`        <option name="EFFECT_TYPE" value="${eff}" />`);
        }
        out.push("      </value>"); out.push("    </option>");
    }
    out.push("  </attributes>", "</scheme>", "");
    return out.join("\n");
}

const file = process.argv[2];
if (!file) usage("usage: generate.mjs <nvim/colors/x.lua>");
const theme = loadTheme(file);
write(path.join(HERE, `${theme.base}.icls`), intellij(theme, palette(theme.text)));
