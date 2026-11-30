include ../tools/common.mk

OUT := $(addsuffix .icls,$(THEMES))

.PHONY: all clean
all: $(OUT)

%.icls: ../nvim/colors/%.lua generate.mjs $(LIB)
	$(NODE) generate.mjs $<

clean:
	rm -f $(OUT)
