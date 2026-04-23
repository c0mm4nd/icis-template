TEX = icis2026_template

.PHONY: all clean

all: $(TEX).pdf

$(TEX).pdf: $(TEX).tex icis.cls icis2026_refs.bib
	latexmk -xelatex -interaction=nonstopmode $(TEX).tex

clean:
	latexmk -C $(TEX).tex
