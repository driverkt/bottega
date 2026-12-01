# bat

`generate.mjs` builds `bottega.tmTheme` from the generated VS Code theme (run `make` in the repo root).

Install:

```sh
mkdir -p "$(bat --config-dir)/themes"
ln -sf /path/to/bottega/bat/bottega.tmTheme "$(bat --config-dir)/themes/"
bat cache --build
bat --list-themes | grep bottega
```

bat names a theme after its file, so the name is `bottega`. Select it with
`--theme="bottega"` in `$(bat --config-file)`, or `export BAT_THEME="bottega"`.
For italic comments and keywords add `--italic-text=always`.
