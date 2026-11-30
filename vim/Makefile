include ../tools/common.mk

OUT := $(addprefix colors/,$(addsuffix .vim,$(THEMES))) \
       $(foreach t,$(THEMES),autoload/lightline/colorscheme/$(subst -,_,$(t)).vim)

.PHONY: all clean
all: $(OUT)

colors/%.vim: ../nvim/colors/%.lua generate.mjs extras.in $(LIB)
	$(NODE) generate.mjs $<

# lightline names can't contain hyphens, so the file name differs from the theme id
define LL
autoload/lightline/colorscheme/$(subst -,_,$(1)).vim: ../nvim/colors/$(1).lua generate.mjs extras.in $(LIB)
	$(NODE) generate.mjs $$<
endef
$(foreach t,$(THEMES),$(eval $(call LL,$(t))))

clean:
	rm -f $(OUT)
