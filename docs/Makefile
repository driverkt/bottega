include ../tools/common.mk

.PHONY: all clean
all: palette.svg

palette.svg: $(SRC) generate.mjs $(LIB)
	$(NODE) generate.mjs $(firstword $(SRC))

clean:
	rm -f palette.svg
