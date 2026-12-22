# Baut aus jeder Markdown-Notiz im Root-Ordner ein PDF (pandoc + xelatex)
# Meta-Dateien (CLAUDE.md, README.md, VEROEFFENTLICHUNG.md) sind keine Notizen -> vom PDF-Build ausnehmen
# (haben kein Titel-Frontmatter und ließen den Build sonst mit "No \title" abbrechen).
SRC := $(filter-out CLAUDE.md README.md VEROEFFENTLICHUNG.md, $(wildcard *.md))
PDF := $(SRC:.md=.pdf)

STYLE = latex/amr-notes-style.tex
FILTER = latex/callouts.lua
FILTER_TABLE = latex/tabellenkopf.lua
FILTER_LINKS = latex/linkfussnoten.lua
FILTER_MDCODE = latex/mdcode.lua
FILTER_LOESUNG = latex/loesungen.lua
PREP = latex/prewiki.py
DATEFMT = latex/gdate.py
TAGS = latex/tags.py
SVGREFS = latex/svgrefs.py

# Inline-Mathematik der Notizen steht teils als \(...\), nicht nur als $...$;
# tex_math_single_backslash schaltet diese Schreibweise im Reader frei (sonst
# landet \mathrm{...} als roher LaTeX-Text außerhalb des Mathe-Modus).
PANDOC_OPTS = -f markdown+tex_math_single_backslash \
	--pdf-engine=xelatex --toc --toc-depth=2 \
	-H $(STYLE) \
	--lua-filter=$(FILTER) \
	--lua-filter=$(FILTER_TABLE) \
	--lua-filter=$(FILTER_LINKS) \
	--lua-filter=$(FILTER_MDCODE) \
	--lua-filter=$(FILTER_LOESUNG) \
	-V lang=de-DE \
	-V papersize=a4 \
	-V geometry:margin=3cm \
	-V fontsize=11pt \
	-V colorlinks=true

# Titelbild-Pfad einer Notiz -- aber nur, wenn die Bilddatei wirklich existiert.
# Fehlt sie (oder der Schlüssel), ist das Ergebnis leer und wird NICHT als
# Prerequisite eingetragen: Make schlägt dann nicht hart fehl ("No rule to make
# target ..."), sondern das Rezept warnt und überspringt das Bild.
titleimg = $(shell p=$$(sed -n -E 's/^(titelbild|titleimage|title-image): *"?([^"]*)"?.*/\2/p' '$(1)' | head -1); [ -n "$$p" ] && [ -f "$$p" ] && printf '%s' "$$p")

# Alle per ![...](images/datei.svg) eingebundenen SVGs einer Notiz. Die
# Konvertierung nach PDF macht pandoc selbst (ruft rsvg-convert auf), es entsteht
# also keine Zwischendatei im Repo. Make braucht die Liste nur als Prerequisites:
# Grafik geaendert -> PDF wird neu gebaut, auch wenn die .md unveraendert blieb.
svgdeps = $(shell python3 $(SVGREFS) < '$(1)')

all: $(PDF)

# Sammel-PDFs aus den SVG-Tafeln (320 × 180 mm je Seite). Bewusst nicht Teil von
# all: Die PDFs sind eingecheckt und ändern sich nur mit den SVG.
TAFELPDF = rsvg-convert -f pdf --unlimited --page-width 320mm --page-height 180mm \
	-w 320mm -h 180mm -o

tafeln:
	$(TAFELPDF) bauleitfaden/IMOU-Solarprojekt.pdf $(sort $(wildcard bauleitfaden/tafeln/*.svg))
	$(TAFELPDF) halterung/Solarhalter-Ansichten.pdf halterung/Solarhalter-3D.svg halterung/Solarhalter-Gelenke.svg
	$(TAFELPDF) elektronik/A02-gehaeuse/Outdoor-Plaene-A02.pdf $(sort $(wildcard elektronik/A02-gehaeuse/*.svg))

.SECONDEXPANSION:

# Metadaten aus dem YAML-Frontmatter ziehen. Die Shell-Funktion meta akzeptiert
# den englischen ODER deutschen Schlüssel (title|titel, ...), strippt optionale
# Anführungszeichen und nimmt den ersten Treffer; fehlt ein Schlüssel -> leer.
# Datum: date|datum hat Vorrang, erstellt: ist Rückfallebene (Obsidian-Konvention
# der Notizen). Bewusst zwei getrennte meta-Aufrufe statt der Alternative
# 'date|datum|erstellt': sed liefert den ersten Treffer in DATEI-Reihenfolge, die
# Priorität hinge sonst davon ab, welcher Schlüssel im Frontmatter oben steht.
# Titelbild ist optional und wird geprüft: existiert die Datei, ist sie zugleich
# Prerequisite (Rebuild bei Bildänderung); ist der Schlüssel gesetzt, die Datei
# aber nicht vorhanden, wird gewarnt und übersprungen (\AmrTitleImage leer).
# Datei-Argumente ($<, $@) sind gequotet, damit Sonderzeichen nicht umbrechen.
DEPS = $(STYLE) $(FILTER) $(FILTER_TABLE) $(FILTER_LINKS) $(FILTER_MDCODE) \
	$(FILTER_LOESUNG) $(PREP) $(DATEFMT) $(TAGS) $(SVGREFS)

%.pdf: %.md $(DEPS) $$(call titleimg,$$*.md) $$(call svgdeps,$$*.md)
	meta() { sed -n -E 's/^('"$$1"'): *"?([^"]*)"?.*/\2/p' "$<" | head -1; }; \
	img="$$(meta 'titelbild|titleimage|title-image')"; \
	if [ -n "$$img" ] && [ ! -f "$$img" ]; then \
	  echo "WARN: Titelbild '$$img' nicht gefunden -- wird übersprungen" >&2; \
	  img=; \
	fi; \
	dat="$$(meta 'date|datum')"; \
	[ -n "$$dat" ] || dat="$$(meta 'erstellt')"; \
	tags="$$(python3 $(TAGS) < "$<")"; \
	python3 $(PREP) < "$<" | pandoc - -o "$@" $(PANDOC_OPTS) \
	  -M title="$$(meta 'title|titel')" \
	  -M subtitle="$$(meta 'subtitle|untertitel')" \
	  -M author="$$(meta 'author|autor')" \
	  -M date="$$(python3 $(DATEFMT) "$$dat")" \
	  -V header-includes="\def\AmrTitleImage{$$img}" \
	  -V header-includes="\def\AmrTags{$$tags}"

clean:
	rm -f $(PDF)

.PHONY: all tafeln clean
