#!/usr/bin/env node
// Generate docs/palette.svg (the swatch image used in README.md) from the Neovim palette.
// GitHub strips inline styles from READMEs, so colored <div>s don't render; an SVG does.
// Usage: node generate.mjs ../nvim/colors/<theme>.lua
import path from "node:path";
import { loadTheme, palette, write, usage } from "../tools/lib.mjs";

const HERE = path.dirname(new URL(import.meta.url).pathname);

function svg(theme, c) {
  const W = 84, H = 56, GAP = 12, M = 28, COLS = 8;
  const width = 2 * M + COLS * W + (COLS - 1) * GAP;
  const sections = [
    ["Accents", ["red", "orange", "yellow", "green", "cyan", "blue", "magenta"].map((n) => [n, c[n]])],
    ["Bright", ["red", "orange", "yellow", "green", "cyan", "blue", "magenta"].map((n) => [n, c[`${n}_bright`]])],
    ["Neutrals", ["bg", "bg_highlight", "bg_elevated", "border", "fg_dim", "fg_muted", "fg", "fg_bright"].map((n) => [n, c[n]])],
  ];
  const rowH = 30 + H + 40 + 14;
  const height = M + sections.length * rowH + 6;
  const out = [
    `<svg xmlns="http://www.w3.org/2000/svg" width="${width}" height="${height}" viewBox="0 0 ${width} ${height}" role="img" aria-label="${theme.title} palette">`,
    `  <rect width="${width}" height="${height}" rx="12" fill="${c.bg}"/>`,
    `  <g font-family="ui-monospace, SFMono-Regular, Menlo, Consolas, monospace">`,
  ];
  sections.forEach(([title, items], s) => {
    const y0 = M + s * rowH;
    out.push(`    <text x="${M}" y="${y0 + 8}" font-size="14" font-weight="bold" fill="${c.fg_muted}">${title}</text>`);
    items.forEach(([name, hex], i) => {
      const x = M + i * (W + GAP), y = y0 + 22;
      out.push(`    <rect x="${x}" y="${y}" width="${W}" height="${H}" rx="8" fill="${hex}" stroke="${c.border}" stroke-width="1"/>`);
      out.push(`    <text x="${x}" y="${y + H + 17}" font-size="12" fill="${c.fg}">${name}</text>`);
      out.push(`    <text x="${x}" y="${y + H + 32}" font-size="11" fill="${c.fg_dim}">${hex}</text>`);
    });
  });
  out.push("  </g>", "</svg>", "");
  return out.join("\n");
}

const file = process.argv[2];
if (!file) usage("usage: generate.mjs <nvim/colors/x.lua>");
const theme = loadTheme(file);
write(path.join(HERE, "palette.svg"), svg(theme, palette(theme.text)));
