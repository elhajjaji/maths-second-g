MAIN = second-complet
CHAPTER_MAIN = chapter
LATEXMK = latexmk
CHAPTER ?=

.PHONY: pdf chapter clean distclean watch

pdf:
	$(LATEXMK) -pdf $(MAIN).tex

chapter:
	@test -n "$(CHAPTER)" || { echo "Usage: make chapter CHAPTER=nombres-et-calculs"; exit 1; }
	@test -f "tex/chapters/$(CHAPTER).tex" || { echo "Chapitre introuvable: tex/chapters/$(CHAPTER).tex"; exit 1; }
	$(LATEXMK) -pdf -jobname="$(CHAPTER)" "chapter-$(CHAPTER).tex"

clean:
	$(LATEXMK) -c $(MAIN).tex
	$(LATEXMK) -c chapter-*.tex

distclean:
	$(LATEXMK) -C $(MAIN).tex
	$(LATEXMK) -C chapter-*.tex
	$(RM) $(MAIN).synctex.gz
	$(RM) *.synctex.gz

watch:
	$(LATEXMK) -pvc -pdf $(MAIN).tex
