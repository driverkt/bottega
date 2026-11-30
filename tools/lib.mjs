// Shared helpers for the generators (vim, vscode, zed, intellij).
// Plain Node (>= 18), no dependencies.
import fs from "node:fs";
import path from "node:path";
import { fileURLToPath } from "node:url";

export const ROOT = path.resolve(path.dirname(fileURLToPath(import.meta.url)), "..");
export const config = JSON.parse(fs.readFileSync(path.join(ROOT, "theme.json"), "utf8"));

// Load a Neovim colorscheme (nvim/colors/<id>[-<variant>].lua): the source of truth.
export function loadTheme(file) {
  const base = path.basename(file, ".lua");
  // "<id>-<variant>" (e.g. meridian-blue), or just "<id>" for a theme with a single variant.
  const cut = base.lastIndexOf("-");
  const id = cut < 0 ? base : base.slice(0, cut);
  const variant = cut < 0 ? "" : base.slice(cut + 1);
  const Variant = variant && variant[0].toUpperCase() + variant.slice(1);
  return { file, base, id, variant, Variant, title: variant ? `${config.name} ${Variant}` : config.name,
           text: fs.readFileSync(file, "utf8") };
}

// The `local c = { ... }` palette table. `none` keeps "NONE" entries (Vim needs them).
export function palette(text, { none = false } = {}) {
  const blk = /local c = \{([\s\S]*?)\n\}/.exec(text)[1];
  const re = none ? /(\w+)\s*=\s*"(#[0-9a-fA-F]{6}|NONE)"/g : /(\w+)\s*=\s*"(#[0-9a-fA-F]{6})"/g;
  const c = {};
  for (const [, k, v] of blk.matchAll(re)) c[k] = v;
  return c;
}

export const a = (hex, alpha) => hex + alpha.toString(16).padStart(2, "0"); // -> #rrggbbaa
export const json = (x) => JSON.stringify(x, null, 2) + "\n";

export function write(file, text) {
  fs.mkdirSync(path.dirname(file), { recursive: true });
  fs.writeFileSync(file, text);
  console.log("wrote", path.relative(process.cwd(), file));
}

export function usage(msg) { console.error(msg); process.exit(2); }
