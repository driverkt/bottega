# Shared by the per-tool Makefiles (vim/, vscode/, zed/, intellij/).
# Each Neovim colorscheme in ../nvim/colors/ is one theme; outputs are derived from the file names.
NODE   ?= node
SRC    := $(wildcard ../nvim/colors/*.lua)
THEMES := $(basename $(notdir $(SRC)))
LIB    := ../tools/lib.mjs ../theme.json
