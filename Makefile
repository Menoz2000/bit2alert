.PHONY: pdf clean

pdf:
	latexmk

clean:
	latexmk -C
