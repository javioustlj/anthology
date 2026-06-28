.PHONY: all clean

all:
	latexmk

clean:
	latexmk -C
	rm -rf build
