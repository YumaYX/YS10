SRCDIR := bin/
DSTDIR := /usr/local/bin/
SRCS   := $(wildcard $(SRCDIR)*)
DESTS  := $(SRCS:$(SRCDIR)%=$(DSTDIR)%)

.PHONY: list install clean

list:
	@cat Makefile

install: $(DESTS)

clean:
	rm -f $(DESTS)

$(DSTDIR)%: $(SRCDIR)%
	install -m 755 $< $@
