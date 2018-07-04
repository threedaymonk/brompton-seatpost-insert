SOURCES = $(wildcard *.scad)
OUTPUTS = $(SOURCES:.scad=.stl)

.PHONY: all clean

all:	$(OUTPUTS)

%.stl:	%.scad
	openscad -o $@ $<

clean:
	rm -f $(OUTPUTS)
