# Build every generated theme file from the Neovim colorschemes (nvim/colors/*.lua).
# Requires: make and Node >= 18. No npm install needed.
#
#   make            regenerate everything that is out of date
#   make -B         force a full regeneration
#   make vscode     just one tool (vim, vscode, zed, intellij, bat, docs)
#   make dist       regenerate and zip the repo
#   make clean      delete generated files

TOOLS := vim vscode zed intellij bat docs
NAME  := $(notdir $(CURDIR))

.PHONY: all $(TOOLS) clean dist help
all: $(TOOLS)

$(TOOLS):
	$(MAKE) -C $@

# bat is derived from the generated VS Code theme
bat: vscode

clean:
	@for d in $(TOOLS); do $(MAKE) -C $$d clean || exit 1; done

dist: all
	cd .. && rm -f $(NAME).zip && zip -qr $(NAME).zip $(NAME)
	@echo "wrote ../$(NAME).zip"

help:
	@sed -n '1,9p' Makefile
