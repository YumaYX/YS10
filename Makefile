SRCDIR := bin/
DSTDIR := $(HOME)/.local/bin/
SRCS   := $(wildcard $(SRCDIR)*)
DESTS  := $(SRCS:$(SRCDIR)%=$(DSTDIR)%)

.PHONY: list install clean

list:
	@cat Makefile

install: $(DESTS)

clean:
	rm -f $(DESTS)

$(DSTDIR):
	mkdir -p $(DSTDIR)

$(DSTDIR)%: $(SRCDIR)% | $(DSTDIR)
	install -m 755 $< $@
