# =============================================================
# Makefile -- sekvDatoveTypy
#
# Pouziti:
#   make                    -- vsechny lekce
#   make listy              -- vse pro lekci o listech
#   make retezce            -- vse pro lekci o retezci
#   make listy-dokument     -- jen vyukovy text (listy)
#   make retezce-dokument   -- jen vyukovy text (retezce)
#   make python             -- spusti demonstracni skripty
#   make clean              -- smaze pomocne soubory (zachova PDF)
#   make distclean          -- smaze vse vcetne PDF
#   make help               -- zobrazi tuto napovedu
# =============================================================

LATEXMK      := latexmk
LATEXMK_OPTS := -pdf -interaction=nonstopmode -halt-on-error -cd
PYTHON       := python3

LISTY_DOCS   := listy/dokument/dokument.pdf \
                listy/prezentace/prezentace.pdf \
                listy/zadani/zadani.pdf

RETEZCE_DOCS := retezce/dokument/dokument.pdf \
                retezce/prezentace/prezentace.pdf \
                retezce/zadani/zadani.pdf

# =============================================================
.DEFAULT_GOAL := all
.PHONY: all listy retezce \
        listy-dokument listy-prezentace listy-zadani \
        retezce-dokument retezce-prezentace retezce-zadani \
        python clean distclean help

all: $(LISTY_DOCS) $(RETEZCE_DOCS)
	@echo "Vse zkompilovano."

listy:   $(LISTY_DOCS)
retezce: $(RETEZCE_DOCS)

listy-dokument:    listy/dokument/dokument.pdf
listy-prezentace:  listy/prezentace/prezentace.pdf
listy-zadani:      listy/zadani/zadani.pdf
retezce-dokument:  retezce/dokument/dokument.pdf
retezce-prezentace: retezce/prezentace/prezentace.pdf
retezce-zadani:    retezce/zadani/zadani.pdf

%.pdf: %.tex
	@echo "-> $(notdir $<)"
	@$(LATEXMK) $(LATEXMK_OPTS) $<

python:
	@echo "-> python/listy.py"; @$(PYTHON) python/listy.py
	@echo "-> python/retezce.py"; @$(PYTHON) python/retezce.py

# =============================================================
clean:
	@echo "Mazem pomocne soubory..."
	@find . ! -path "./.git/*" \( \
	    -name "*.aux" -o -name "*.log" -o -name "*.out" -o -name "*.toc" \
	    -o -name "*.bbl" -o -name "*.blg" -o -name "*.bcf" -o -name "*.run.xml" \
	    -o -name "*.fls" -o -name "*.fdb_latexmk" -o -name "*.synctex.gz" \
	    -o -name "*.xdv" -o -name "*.nav" -o -name "*.snm" -o -name "*.vrb" \
	\) -delete
	@echo "Hotovo."

distclean: clean
	@find . ! -path "./.git/*" -name "*.pdf" -delete
	@echo "Smazany i PDF soubory."

help:
	@echo ""
	@echo "sekvDatoveTypy -- Makefile"
	@echo "------------------------------------------------"
	@echo "  make                    vsechny lekce"
	@echo "  make listy              lekce o listech"
	@echo "  make retezce            lekce o retezci"
	@echo "  make listy-dokument     jen vyukovy text (listy)"
	@echo "  make retezce-dokument   jen vyukovy text (retezce)"
	@echo "  make python             demonstracni skripty"
	@echo "  make clean              pomocne soubory"
	@echo "  make distclean          vse vcetne PDF"
	@echo ""
