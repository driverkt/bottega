#!/usr/bin/env node
// Generate a bat / Sublime Text theme (bat/<id>.tmTheme) from the generated VS Code theme.
//
// bat uses Sublime syntaxes and TextMate-style scope selectors, which are the same idea
// as VS Code's tokenColors, so the VS Code theme is the input here (make builds it first).
//
// Usage: node generate.mjs ../nvim/colors/<theme>.lua
import fs from "node:fs";
import path from "node:path";
import crypto from "node:crypto";
import { loadTheme, write, usage } from "../tools/lib.mjs";

const HERE = path.dirname(new URL(import.meta.url).pathname);
const esc = (s) => String(s).replace(/&/g, "&amp;").replace(/</g, "&lt;").replace(/>/g, "&gt;");
const hex6 = (c) => c.slice(0, 7); // tmTheme colors may carry alpha (#RRGGBBAA); keep both forms valid

function dict(entries, indent) {
  const pad = " ".repeat(indent);
  return entries.map(([k, v]) => `${pad}<key>${esc(k)}</key>\n${pad}<string>${esc(v)}</string>`).join("\n");
}

function build(theme) {
  const vs = JSON.parse(fs.readFileSync(path.join(HERE, "..", "vscode", `${theme.base}.json`), "utf8"));
  const c = vs.colors;
  const globalSettings = [
    ["background", c["editor.background"]],
    ["foreground", c["editor.foreground"]],
    ["caret", c["editorCursor.foreground"]],
    ["selection", c["editor.selectionBackground"]],
    ["lineHighlight", c["editor.lineHighlightBackground"]],
    ["invisibles", c["editorWhitespace.foreground"]],
    ["gutter", c["editor.background"]],
    ["gutterForeground", c["editorLineNumber.foreground"]],
    ["findHighlight", c["editor.findMatchBackground"] || c["editor.selectionBackground"]],
  ].filter(([, v]) => v);

  const rules = [];
  for (const t of vs.tokenColors) {
    const scopes = Array.isArray(t.scope) ? t.scope : [t.scope];
    const s = t.settings || {};
    const entries = [];
    if (s.foreground) entries.push(["foreground", hex6(s.foreground)]);
    if (s.background) entries.push(["background", hex6(s.background)]);
    entries.push(["fontStyle", s.fontStyle || ""]);
    rules.push({ name: scopes[0], scope: scopes.join(", "), entries });
  }

  const uuid = crypto.createHash("sha1").update(`bat-${theme.base}`).digest("hex")
    .replace(/^(.{8})(.{4})(.{4})(.{4})(.{12}).*$/, "$1-$2-$3-$4-$5");
  const out = `<?xml version="1.0" encoding="UTF-8"?>
<!DOCTYPE plist PUBLIC "-//Apple//DTD PLIST 1.0//EN" "http://www.apple.com/DTDs/PropertyList-1.0.dtd">
<!-- ${theme.title}: bat / Sublime Text theme.
     GENERATED from vscode/${theme.base}.json by bat/generate.mjs. Edit nvim/colors/${theme.base}.lua instead. -->
<plist version="1.0">
<dict>
  <key>name</key>
  <string>${esc(theme.title)}</string>
  <key>uuid</key>
  <string>${uuid}</string>
  <key>settings</key>
  <array>
    <dict>
      <key>settings</key>
      <dict>
${dict(globalSettings, 8)}
      </dict>
    </dict>
${rules.map((r) => `    <dict>
      <key>name</key>
      <string>${esc(r.name)}</string>
      <key>scope</key>
      <string>${esc(r.scope)}</string>
      <key>settings</key>
      <dict>
${dict(r.entries, 8)}
      </dict>
    </dict>`).join("\n")}
  </array>
</dict>
</plist>
`;
  write(path.join(HERE, `${theme.base}.tmTheme`), out);
  return rules.length;
}

const file = process.argv[2];
if (!file) usage("usage: generate.mjs <nvim/colors/x.lua>");
console.log(build(loadTheme(file)), "rules");
