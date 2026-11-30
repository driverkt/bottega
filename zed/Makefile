include ../tools/common.mk

OUT := $(addsuffix .json,$(THEMES))

.PHONY: all clean
all: $(OUT)

%.json: ../nvim/colors/%.lua generate.mjs $(LIB)
	$(NODE) generate.mjs $<

clean:
	rm -f $(OUT)
