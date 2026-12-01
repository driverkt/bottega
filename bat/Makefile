include ../tools/common.mk

OUT := $(addsuffix .tmTheme,$(THEMES))

.PHONY: all clean
all: $(OUT)

# built from the generated VS Code theme (the top-level Makefile builds vscode first)
%.tmTheme: ../vscode/%.json generate.mjs $(LIB)
	$(NODE) generate.mjs ../nvim/colors/$*.lua

clean:
	rm -f $(OUT)
