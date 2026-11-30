include ../tools/common.mk

OUT := $(addprefix colors/,$(addsuffix .vim,$(THEMES)))

.PHONY: all clean
all: $(OUT)

colors/%.vim: ../nvim/colors/%.lua generate.mjs extras.in $(LIB)
	$(NODE) generate.mjs $<

clean:
	rm -f $(OUT)
