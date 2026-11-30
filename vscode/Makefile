include ../tools/common.mk

OUT := $(addsuffix .json,$(THEMES))

.PHONY: all clean
all: $(OUT) package.json

%.json: ../nvim/colors/%.lua generate.mjs $(LIB)
	$(NODE) generate.mjs theme $<

package.json: generate.mjs $(LIB) $(SRC)
	$(NODE) generate.mjs package

clean:
	rm -f $(OUT) package.json
