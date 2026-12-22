# Build-Hinweise & bekannte Stolpersteine

Kurze Doku zu Problemen, die beim PDF-Build (`make` im Root → `pandoc` + `xelatex`)
aufgetreten sind, und wie sie in `amr-notes-style.tex` gelöst wurden.

## 1. `Undefined control sequence \hypersetup` (pandoc ≥ 3.10)

**Symptom:** `make clean && make` bricht schon beim ersten PDF ab:

```
! Undefined control sequence.
l.195 \hypersetup
make: *** [ausrüstung.pdf] Error 43
```

**Ursache:** Der Style wird via `pandoc -H latex/amr-notes-style.tex` als
*header-includes* in die Präambel eingefügt. Bis pandoc 3.9 landete dieser Block
**nach** dem Laden von `hyperref`; seit **pandoc 3.10** wird er **davor**
eingefügt. Der direkte Aufruf `\hypersetup{...}` traf damit auf ein noch nicht
geladenes `hyperref`-Paket → undefinierter Befehl.

Nachweis im generierten `.tex`:

```
2:   \PassOptionsToPackage{unicode}{hyperref}   % nur Optionen
195: \hypersetup{...}                            % unser Style — zu früh!
226: \usepackage{bookmark}                       % lädt hyperref
232: \hypersetup{...}                            % pandocs eigener Aufruf
```

**Fix:** Aufruf bis `\begin{document}` verzögern. Dann ist `hyperref` sicher
geladen und unsere Farben überschreiben zusätzlich pandocs Default (`Maroon`):

```latex
\AtBeginDocument{\hypersetup{colorlinks=true, linkcolor=amrcyan,
  urlcolor=amrcyan, citecolor=amrcyan}}
```

## 2. `Missing character: There is no ✓ (U+2713)`

**Symptom:** Warnung (kein Abbruch) beim Build, z. B. für `KI_claude_gemini.pdf`:

```
[WARNING] Missing character: There is no ✓ (U+2713) in font DejaVuSerif.ttf
```

**Ursache:** Der Style deckt per `\newunicodechar` nur das fette Häkchen
`✔` (U+2714) ab, nicht die schmale Variante `✓` (U+2713). Die Serifen-Schrift
DejaVuSerif enthält U+2713 nicht → Zeichen fällt im PDF aus.

**Fix:** Zusätzliches Glyphen-Mapping auf den DejaVu-Sans-Fallback (`\dvsansfb`):

```latex
\newunicodechar{✓}{{\dvsansfb\symbol{"2713}}}
```

> Merke: Fehlt künftig ein weiteres Sonderzeichen mit ähnlicher Warnung, in
> `amr-notes-style.tex` im Glyphen-Fallback-Block eine analoge `\newunicodechar`-
> Zeile ergänzen (Codepoint als Hex hinter `\symbol{"..."}`).

## 3. Code läuft über den rechten Rand (lange Zeilen in ```lang-Blöcken)

**Symptom:** Lange Zeilen in syntax-gehighlighteten Codeblöcken (` ```bash `,
` ```md ` …) werden im PDF **rechts abgeschnitten** statt umgebrochen.

**Ursache:** Codeblöcke *mit* Sprache rendert pandoc über die `Highlighting`-
Umgebung (fancyvrb `Verbatim`, in `Shaded` gewickelt). fancyvrb bricht lange
Zeilen **nicht** um → Überlauf über den Satzspiegel. (Die `verbatim`-Panelfläche
und `\verbatim@font` greifen nur bei Blöcken *ohne* Sprache — nicht hier.)

**Fix:** `Highlighting` mit `fvextra` neu definieren (`breaklines`,
`breakanywhere`). Unser `-H`-Header wird **nach** pandocs eigener
`\DefineVerbatimEnvironment{Highlighting}` eingefügt, daher gewinnt unsere Fassung:

```latex
\usepackage{fvextra}
\DefineVerbatimEnvironment{Highlighting}{Verbatim}{%
  commandchars=\\\{\}, fontsize=\footnotesize,
  breaklines, breakanywhere,
  breaksymbolleft={\textcolor{amrline}{\footnotesize$\hookrightarrow$}}}
```

Umgebrochene Zeilen bekommen links ein dezentes `↪` in Linienfarbe als
Fortsetzungsmarke.

## 4. `Missing \begin{document}` durch `@` in eigenen Makronamen

**Symptom:** Nach dem Ergänzen eigener Hilfsmakros in `amr-notes-style.tex`
(z. B. für die Tabellen-Zebra-Streifen) bricht **jedes** PDF ab:

```
! LaTeX Error: Missing \begin{document}.
l.178 \let\amr@o
                ldlongtable\longtable
! Package array Error:  Illegal pream-token (\let): `c' used.
```

**Ursache:** Der Style wird via `pandoc -H` in den **Dokument**-Preamble der
generierten `.tex` eingefügt — *nicht* in eine `.sty`/`.cls`. Dort ist `@`
**kein Buchstabe** (Catcode 12). `\amr@oldlongtable` zerfällt in `\amr` +
Text `@oldlongtable`; `\amr` ist undefiniert → TeX verschluckt sich und meldet
Folgefehler bis „Missing `\begin{document}`".

**Fix:** Entweder das `@`-nutzende Stück in `\makeatletter … \makeatother`
klammern (so macht es der Style bei `\verbatim@font` und `\@title`) **oder** —
einfacher — Makronamen ganz ohne `@` wählen:

```latex
\let\amrOldLongtable\longtable          % statt \amr@oldlongtable
\let\amrEndOldLongtable\endlongtable
\renewenvironment{longtable}{%
  \rowcolors{2}{amrzebra}{white}\amrOldLongtable}{\amrEndOldLongtable}
```

> Merke: `\rowcolors` ist hier verfügbar, obwohl pandoc `xcolor` **ohne**
> `[table]` lädt — weil der Style danach `colortbl` lädt. Neue Tabellen-Farb-
> tricks also erst testen; ein `\usepackage[table]{xcolor}` im Style wäre ein
> Options-Clash (xcolor ist schon geladen).

## 5. Akademische Mathe-Schrift + Task-List-Checkboxen

**Ziel:** Formeln/Berechnungen (`$…$`, `\[…\]`) sollen in einer akademischen
Mathe-Schrift erscheinen (statt blassem Computer-Modern-Default), und
Task-List-Checkboxen `- [x]` als **abgehakter Haken** statt als X-Kästchen.

**Mathe-Font:** `unicode-math` + **TeX Gyre Pagella Math** (OpenType, Palatino-
Stil — harmoniert mit dem Pagella-Fließtext). Font liegt lokal (`fonts/
texgyrepagella-math.otf`, aus dem TeX-Live-Baum kopiert → kein Systemzwang).

```latex
\usepackage{unicode-math}
\setmathfont{texgyrepagella-math.otf}[Path=\AmrPath fonts/]
```

- pandoc lädt `amsmath`/`amssymb` im Template; unser `-H`-Header (und damit
  `unicode-math`) kommt **danach** und übernimmt die Symbole. Etwaige
  „redefined"-Meldungen im Log sind **harmlos** (kein Abbruch).

**Checkboxen:** pandoc rendert `- [ ]`/`- [x]` als Mathe-Symbole
`\square`/`\boxtimes`. Wir hängen beide auf echte DejaVu-Sans-Vektorglyphen um —
☐ (U+2610) offen; erledigt = **schwarzes Kästchen ☐ + rotes Häkchen ✓** (U+2713)
zentriert darüber (via `\ooalign`, zwei getrennt einfärbbare Glyphen; das
Einzelglyph ☑/U+2611 ginge nur einfarbig):

```latex
\definecolor{amrcheckred}{HTML}{FF3B5C}   % Haken-Rot aus AMR-Dashboard-Farbdesign
\AtBeginDocument{%
  \ifdefined\square\def\square{\mbox{\dvsansfb\symbol{"2610}}}\fi
  \ifdefined\boxtimes\def\boxtimes{\mbox{\ooalign{%
    \hfil{\dvsansfb\symbol{"2610}}\hfil\cr
    \hfil\raisebox{0.15ex}{\dvsansfb\color{amrcheckred}\symbol{"2713}}\hfil\cr}}}\fi}
```

- `\ooalign` überlagert die beiden `\cr`-Zeilen deckungsgleich; das `\hfil…\hfil`
  zentriert jede Glyphe, `\raisebox` hebt das Häkchen minimal ins Kästchen.
- `\AtBeginDocument` + `\ifdefined`: greift **erst nach** dem Laden von
  `unicode-math`/`amssymb` (sonst sind die Symbole noch nicht definiert) und
  lässt Dokumente **ohne** Checkboxen unberührt.
- `\mbox` schaltet aus dem Mathemodus (`$\boxtimes$`) in echten Text, sodass die
  Glyphen aus `\dvsansfb` (DejaVu Sans) statt aus dem Mathe-Font kommen.
- Häkchen-Rot = **#FF3B5C** aus `AMR-Dashboard-Farbdesign` (eigenes `amrcheckred`,
  damit das für hellen Grund abgedunkelte `amrred` #C21E3C „kritisch" vorbehalten
  bleibt). Grüner Haken → `amrgreen`, neutral → Farbe weglassen.

## 6. Farbpalette — abgeleitet aus AMR-Dashboard-Farbdesign (heller Grund)

**Grundsatz:** Alle Farben der Notiz-PDFs stammen aus dem kanonischen
`AMR-Dashboard-Farbdesign` (`.pdf`/`.tex`) — **für die Harmonie** mit den
`<…>-VIS.html`-Dashboards. Das Dashboard ist aber ein **Dunkel**-Schema; die
Notiz-PDFs haben einen **hellen** Grund. Deshalb sind die Akzente bewusst
**abgedunkelt** (Kontrast auf Hell) — **Lesbarkeit/Druck hat Vorrang** vor
exakten Hex-Werten. Die vividen Dashboard-Akzente (#00E5FF u. a.) wären auf
Panel-Weiß (#F2F6FA) zu grell/kontrastarm.

| Notiz-Token (`amr-notes-style.tex`) | Wert | Herkunft (Dashboard) |
|---|---|---|
| `amrdark`  | `#0B131E` | `--bg` (exakt) — Titel/Balken |
| `amrpanel` | `#F2F6FA` | `--white-lv` (exakt) — Panelflächen |
| `amrmut`   | `#5C6E82` | `--dim` (exakt) — Sekundär/Meta |
| `amrline`  | `#C9D5E2` | `--line` #1D2C40 **aufgehellt** |
| `amrcyan`  | `#007A99` | `--cyan` #00E5FF **abgedunkelt** |
| `amrgreen` | `#0B8A3E` | `--green` #00FF66 **abgedunkelt** |
| `amrorange`| `#C25E0F` | `--orange` #FF8A3D **abgedunkelt** |
| `amrred`   | `#C21E3C` | `--red` #FF3B5C **abgedunkelt** (kritisch) |
| `amrtxt`   | `#1A2430` | Hell-Theme-Text (Gegenstück zu `--txt` #E6EEF5) |
| `amrzebra` | `#EDF4F6` | sehr helle Cyan-Tönung (Tabellenstreifen) |
| `amrcheckred` | `#FF3B5C` | `--red` (exakt, **vivid**) — nur der Haken |
| `amrwarm` | `#C1121F` | **außerhalb** der Palette — explizit gesetzt (warmer Akzent, s. Abschnitt 8) |

> **Nicht „korrigieren":** Die abgedunkelten Akzente sind **Absicht**, keine
> Abweichung. Wer exakt-vivide Dashboard-Hex will, müsste das PDF auf ein
> Dunkel-Theme umstellen (dann Grund #0B131E, Text #E6EEF5, Akzente vivid) —
> bewusst **nicht** gewählt (tintenintensiv, print-unfreundlich). Einzige vivide
> Ausnahme ist der Checkbox-Haken (`amrcheckred`), weil eine kleine Akzentglyphe
> die Signalfarbe verträgt. Neue Farben ausschließlich aus der Dashboard-Palette
> ableiten (nicht frei wählen). Zweite bewusste Ausnahme: `amrwarm` #C1121F
> (Abschnitt 8) — explizit so gesetzter warmer Akzent, nicht aus dem Dashboard
> abgeleitet.

## 7. Callout schluckt seinen Inhalt: rohes `\qty{…}` im PDF

**Symptom:** Der Build läuft **fehler- und warnungsfrei** durch, aber im fertigen
PDF steht im farbigen Kasten statt der gesetzten Formel roher, escapeter LaTeX-
Code — und der komplette Kastentext klebt fett in der **Titelzeile**:

```
Rezept: Masse-Schnelltest 1. Multimeter auf Spannungsmessung stellen. […]
4. Zeigt das Gerät \{}qty{12}{\{}volt} an, ist an diesem Punkt Masse vorhanden.
```

Die Signatur `\{}qty{…}` (statt „12 V") ist der eindeutige Fingerabdruck dieses
Fehlers.

**Ursache:** `callouts.lua` nimmt den **ersten Absatz** des Blockquotes als
Kastentitel, zieht ihn durch `pandoc.utils.stringify()` und `tex_escape()` und
gibt ihn als *Rohtext* an `\begin{callout}{farbe}{titel}` weiter (Filter Z. 27–35).
Der **Rest** ab `el.content[2]` bleibt dagegen als Block erhalten und wird normal
gerendert — inklusive Mathe.

Fehlt nun nach der `> [!typ] Titel`-Zeile die **`>`-Leerzeile**, ist der gesamte
Kastentext für pandoc *ein einziger Absatz*. Er wandert damit komplett in den
Titel — und `tex_escape` macht aus `$\qty{12}{\volt}$` folgerichtig
`\textbackslash{}qty\{12\}…`. **Kein Fehler, keine Warnung** — nur ein kaputtes PDF.

**Fix (im Markdown, nicht im Filter):** Titel und Körper mit einer `>`-Leerzeile
trennen — das ist dieselbe Regel wie in CLAUDE.md („In Blockquotes trennt eine
`>`-Leerzeile die Absätze"), sie ist hier nur besonders folgenreich:

```markdown
> [!tip] Rezept: Masse-Schnelltest
>                                      ← diese Zeile ist Pflicht
> 1. Multimeter auf Spannungsmessung stellen.
> 2. Zeigt das Gerät $\qty{12}{\volt}$ an, ist Masse vorhanden.
>
> Der Trick: Man baut sich mit dem Messgerät selbst einen Stromkreis.
```

**Prüfung vor dem Commit** — findet alle Callouts, denen die Leerzeile fehlt:

```bash
awk '/^> \[!/{t=NR; titel=$0; getline; if ($0 != ">") print t": "titel}' *.md
```

Gegenprobe am fertigen PDF (muss leer bleiben):

```bash
pdftotext -layout datei.pdf - | grep "qty\|textbackslash"
```

> **Merke:** Der Kastentitel ist **immer** reiner Text — dort funktionieren weder
> Mathe (`$…$`) noch siunitx noch Wikilinks. Alles Gesetzte gehört in den Körper
> **hinter** die `>`-Leerzeile. Zweitfolge derselben Regel: Aufeinanderfolgende
> `> **1.** …`-Zeilen ohne Trenner laufen zu einem Fließtext-Absatz zusammen — im
> Kasten darum echte Markdown-Listen (`> 1.` / `> -`) verwenden.

## 8. Warmer Akzent `amrwarm` (#C1121F): Tags und Code-Kommentare

**Ziel:** Zwei Elemente vom Cyan-Primärakzent auf einen warmen Rotakzent
umstellen: die **Tag-Chips** unter dem Untertitel und die **Kommentare in
Codeblöcken**. (Die 3pt-Titel-Trennlinie war kurzzeitig ebenfalls `amrwarm`,
wurde aber auf `amrcyan` zurückgestellt.)

**Umsetzung Tags:** Farbtausch `amrcyan` → `amrwarm` in `\amrtagchip`;
zusätzlich entfiel der Panel-Hintergrund (`\colorbox{amrpanel}` entfernt) —
die #tags stehen jetzt frei im warmen Akzent.

**Umsetzung Code-Kommentare:** pandoc setzt syntax-gehighlighteten Code über
Token-Makros (`\CommentTok`, `\KeywordTok`, …), Kommentare im Default als
blasses Cyan-Kursiv. Stolperstein: Diese Makros werden von pandoc **nur dann**
in die Präambel geschrieben, wenn das Dokument tatsächlich gehighlighteten
Code enthält. Ein direktes `\renewcommand{\CommentTok}` im Style bräche daher
jedes PDF **ohne** Codeblöcke ab (undefinierter Befehl). Fix nach demselben
Muster wie die Checkboxen (Abschnitt 5): `\AtBeginDocument` + `\ifdefined`.

```latex
\AtBeginDocument{%
  \ifdefined\CommentTok
    \renewcommand{\CommentTok}[1]{\textcolor{amrwarm}{\textit{#1}}}\fi
  \ifdefined\DocumentationTok
    \renewcommand{\DocumentationTok}[1]{\textcolor{amrwarm}{\textit{#1}}}\fi
  \ifdefined\CommentVarTok
    \renewcommand{\CommentVarTok}[1]{\textcolor{amrwarm}{\textit{#1}}}\fi}
```

- Drei Token einheitlich: `CommentTok` (normale Kommentare, z. B. `# …` in
  bash), `DocumentationTok` (Doku-Kommentare wie `///`, Docstrings),
  `CommentVarTok` (`@param` u. ä.). Kursiv bleibt erhalten, nur die Farbe ändert
  sich.

**Sonderfall ` ```markdown `-Blöcke:** skylighting kennt in Markdown keine
Kommentare — `#tag`-Zeilen (ohne Leerzeichen nach `#`) sind `NormalTok`
(Fließtextfarbe), `# Überschrift`-Zeilen Header-Token (blau). Damit solche
Blöcke wie ` ```bash ` aussehen, setzt der Lua-Filter **`mdcode.lua`**
(im Makefile eingebunden) ` ```markdown `/` ```md `-Blöcke selbst: Zeilen,
die mit `#` beginnen, als `\CommentTok` (warm), alle anderen als `\NormalTok`.
Dazu gehören zwei Absicherungen im Style (`\AtBeginDocument`): die Token-Makros
per `\providecommand`-Fallback und eine leere `Shaded`-Umgebung — pandoc
definiert beides nur, wenn das Dokument *eigenes* Highlighting enthält; ein
Dokument, dessen einzige Codeblöcke der Filter ersetzt, bräche sonst ab.
- `amrwarm` #C1121F ist **bewusst nicht** aus der Dashboard-Palette abgeleitet
  (explizit so gesetzt) — siehe Ausnahme-Hinweis in Abschnitt 6. Nicht mit
  `amrred` #C21E3C („kritisch") oder `amrcheckred` #FF3B5C (Checkbox-Haken)
  verwechseln oder zusammenlegen.

## 9. `File 'siunitx.sty' not found` (minimales TeX Live, z. B. Linux-Sandbox)

**Symptom:** Der Build bricht in der Präambel ab:

```
! LaTeX Error: File `siunitx.sty' not found.
l.188 \sisetup
make: *** [KI_prompts.pdf] Error 43
```

**Ursache:** Der Style lädt `siunitx` (Abschnitt „Einheiten"). In Ubuntu/Debian
steckt das Paket **nicht** in `texlive-latex-extra`/`-recommended`, sondern in
`texlive-science`.

**Fix mit Root:**

```bash
sudo apt-get install -y --no-install-recommends texlive-science
```

**Fix ohne Root** (tlmgr im User-Mode; bei älterem TeX Live muss das
**historische Repo desselben Jahres** angegeben werden, sonst verweigert tlmgr
den Cross-Release-Zugriff — Jahr per `tlmgr --version` prüfen):

```bash
tlmgr init-usertree
tlmgr --usermode \
  --repository https://ftp.tu-chemnitz.de/pub/tug/historic/systems/texlive/2021/tlnet-final \
  install siunitx
```

Danach liegt `siunitx.sty` unter `$TEXMFHOME/tex/latex/siunitx/` und der
`make`-Build läuft durch.

## 10. SVG-Grafiken in Notizen (`images/`, `rsvg-convert`)

**Konvention:** Grafiken liegen als SVG unter `images/`. Eingebunden wird mit
normaler Markdown-Bildsyntax — Alt-Text wird zur Bildunterschrift („Abbildung
1: …"), `width` skaliert relativ zur Textbreite:

```markdown
![Fällschnitt-Technik: Fallkerb, Fällschnitt und Bruchleiste](images/faellschnitt-fallkerb-bruchleiste.svg){width=100%}
```

**Kein Zwischenschritt nötig:** `graphicx` unter xelatex kann zwar kein SVG,
aber **pandoc konvertiert selbst** — es ruft `rsvg-convert` auf und reicht ein
PDF an LaTeX weiter (Vektor bleibt Vektor, keine Rasterung). Es entsteht keine
Datei im Repo; in `images/` liegen nur die SVGs. Ein eigener Konvertierungs-
schritt im Makefile (`%.pdf: %.svg` + Lua-Filter für den Pfad) wurde getestet
und wieder verworfen: doppelte Arbeit ohne Gegenwert.

**Voraussetzung:** `rsvg-convert` im PATH (macOS: `brew install librsvg`,
Debian/Ubuntu: `apt-get install librsvg2-bin`). Fehlt es, bricht der Build ab:

```
[WARNING] Could not convert image /var/folders/.../faellschnitt-fallkerb-bruchleiste.svg:
  check that rsvg-convert is in path.
Error producing PDF.
! Package svg Error: File `faellschnitt-fallkerb-bruchleiste_svg-tex.pdf' is missing.
```

**Rebuild bei geänderter Grafik:** `latex/svgrefs.py` liest die Notiz von stdin
und listet die eingebundenen SVG-Pfade; das Makefile trägt sie über
`$(call svgdeps,$*.md)` als Prerequisites ein. Ohne das würde `make` eine
überarbeitete Grafik ignorieren, solange die `.md` unverändert bleibt.

> [!warning] Obsidian-Embeds funktionieren nicht
>
> `prewiki.py` ersetzt **jedes** `[[…]]` durch `\wikiref{…}` und zerlegt dabei
> auch die Bild-Einbettung — das `!` bleibt als Literal stehen:
>
> ```
> ![[images/bild.svg]]  ->  !`\wikiref{images/bild.svg}`{=latex}
> ```
>
> Immer die Klammer-Syntax `![alt](images/datei.svg)` verwenden. Obsidian zeigt
> die Grafik damit ebenfalls an.

**Warum die SVG-Liste ein eigenes Skript ist:** Der naheliegende Einzeiler
`$(shell grep -o -E '!\[…\]\(…\.svg\)' '$(1)')` scheitert — Make zählt beim
Parsen die Klammern *innerhalb* der Regex mit, `\)` beendet den
`$(shell …)`-Ausdruck vorzeitig. Symptom ist ein irreführendes
`/bin/sh: -c: line 0: unexpected EOF while looking for matching ''`, gefolgt von
`Nothing to be done for 'all'`. Deshalb liegt die Regex in `svgrefs.py`.

## 11. Zeichen aus Formeln fallen im PDF aus (Indizes, griechische Buchstaben)

**Symptom:** Warnung ohne Abbruch; im PDF steht an der Stelle nichts (in
`pdftotext` ein `▯`). Gefunden in den Klimaschulungs-Notizen, Juli 2026:

```
[WARNING] Missing character: There is no ₃ (U+2083) in font texgyrepagella-regular
[WARNING] Missing character: There is no 𝛺 (U+1D6FA) in font texgyrepagella-regular
```

Aus `C₃H₂F₄` wurde `C▯H₂F▯`, aus `\mathrm{k\Omega}` wurde `k▯`. Zwei **verschiedene**
Ursachen, die nur gleich aussehen.

### 11a Tiefgestellte Ziffern im Fließtext (`C₃H₂F₄`)

**Ursache:** Pagella enthält **überhaupt keine** tiefgestellten Ziffern — auch
nicht die scheinbar funktionierenden. Nachprüfbar:

```bash
otfinfo -u latex/fonts/texgyrepagella-regular.otf | grep -cE '^uni208[0-9]'   # -> 0
```

Dass `₁`, `₂` und `ₙ` trotzdem erscheinen, liegt allein an drei
`\newunicodechar`-Zeilen im Style, die auf `\textsubscript{}` umbiegen. **`₀` und
`₃`–`₉` fehlen in dieser Liste** und fallen deshalb aus. `CO₂` geht durch,
`C₃H₂F₄` nicht — was den Fehler so leicht übersehbar macht.

**Zwei gültige Fixe**, je nach Ort des Zeichens:

| Weg | Wann |
|---|---|
| In der Notiz: `$\mathrm{C_3H_2F_4}$` statt `C₃H₂F₄` | **bevorzugt** — Formeln gehören ohnehin in Mathe-Syntax, und es wirkt in jedem Notiz-Ordner |
| Im Style: `\newunicodechar{₃}{\textsubscript{3}}` analog zu § 2 | wenn das Zeichen in Überschrift oder Fließtext stehen muss, wo kein Mathe-Modus möglich ist |

### 11b Griechische Buchstaben in `\mathrm{}` (`\mathrm{k\Omega}`)

**Ursache:** `unicode-math` bildet `\Omega` auf U+1D6FA ab. `\mathrm{}` schaltet
dabei auf die aufrechte **Text**-Familie (Pagella-regular) — und dort fehlt dieser
Codepoint. Außerhalb von `\mathrm{}` setzt `unicode-math` dasselbe Zeichen aus
`texgyrepagella-math.otf`, wo es vorhanden ist.

Der Beweis stand in einer einzigen Tabellenzeile, beide Varianten nebeneinander:

```latex
| $R$ | Widerstand | $\Omega$ | $1\,\mathrm{k\Omega} = 10^3\,\Omega$ |
```

```
𝑅   Widerstand   Ω   1 k▯ = 10³ Ω        % \Omega allein: korrekt — in \mathrm{}: weg
```

**Fix:** Das Makro aus der `\mathrm`-Gruppe herausziehen, Einheitenpräfix und
Symbol trennen:

```latex
\mathrm{k\Omega}          ->  \mathrm{k}\Omega
\mathrm{V \cdot k\Omega}  ->  \mathrm{V \cdot k}\Omega
```

> **Merke:** Nie ein griechisches Mathe-Makro in `\mathrm{}` einschließen. Der
> `\newunicodechar`-Weg aus § 2 hilft hier **nicht** — das Zeichen steht nicht als
> Unicode in der Quelle, sondern entsteht erst beim Satz aus dem Makro.

### 11c Warum das monatelang unsichtbar bleibt

`make` baut nur, was sich geändert hat. Steht das PDF einmal, erscheint die
Warnung nie wieder — der Fehler bleibt im fertigen Dokument stehen. Voller
Durchlauf ohne die PDFs zu löschen, mit Zuordnung Warnung → Notiz:

```bash
make -B > build.log 2>&1
awk '/-o "[^"]*\.pdf"/ { match($0, /-o "[^"]*\.pdf"/); f=substr($0, RSTART+4, RLENGTH-5) }
     /Missing character/ { print f" | "$0 }' build.log | sort -u
```

Das `awk` ist nötig, weil die Warnung selbst die Quelldatei **nicht** nennt — der
Name steht nur in der pandoc-Kommandozeile davor. Ergänzend ein Inventar aller
Nicht-ASCII-Zeichen über alle Notizen, das auch Zeichen zeigt, die (noch) keine
Warnung erzeugen:

```bash
python3 -c "import glob,collections,unicodedata; c=collections.Counter()
for f in glob.glob('*.md'):
    c.update(ch for ch in open(f,encoding='utf-8').read() if ord(ch)>127)
[print(f'{n:5d}  U+{ord(ch):04X}  {ch}') for ch,n in c.most_common()]"
```

## 12. `<details>`-Klappblöcke: im PDF steht die Lösung offen da

**Symptom:** Eine Übungsnotiz versteckt Lösungen mit dem HTML-Klappblock, der in
Obsidian funktioniert:

```markdown
<details><summary>Lösung</summary>

$$U_2 = \dots$$
</details>
```

Im PDF ist nichts versteckt. Statt eines Knopfes steht eine nackte Zeile „Lösung"
und darunter die vollständige Lösung — **ohne Fehler oder Warnung im Build**.

**Ursache:** pandoc behandelt `<details>` als HTML-Block *mit Markdown-Inhalt*
(`markdown_in_html_blocks`). Die Tags werden zu `RawBlock (Format "html")` bzw.
`RawInline` und fallen beim LaTeX-Schreiben weg; der **Text dazwischen bleibt** und
wird ganz normal gesetzt. Nachweisbar im AST:

```
,RawBlock (Format "html") "<details>"
,RawBlock (Format "html") "<summary>"
,Plain [Str "L\246sung"]
,RawBlock (Format "html") "</summary>"
,Para [Math DisplayMath "U_2 = …"]     % <- wird gesetzt
,RawBlock (Format "html") "</details>"
```

> **Die Zerlegung des `<summary>` hängt an der pandoc-Version.** Ältere Fassungen
> lieferten den Tag *inline* als
> `Para [RawInline "<summary>", Str "Lösung", RawInline "</summary>"]`, pandoc 3.10
> dagegen als **eigenen RawBlock** mit dem Text in einem separaten `Plain` (oben
> abgedruckt). `loesungen.lua` erkennt beide Formen plus den Fall, dass
> `<details><summary>…</summary>` komplett in *einem* RawBlock landet. Fehlt eine
> davon, rutscht das Wort „Lösung" als nackter Absatz in den Anhang — kein Fehler,
> keine Warnung, nur eine überzählige Zeile über der Lösung.

**Warum kein echter Klapp-Knopf:** PDF kennt umschaltbare Ebenen (OCG, Paket
`ocgx2`), und das funktioniert unter XeLaTeX auch — in Adobe Acrobat Reader
geprüft (Jan, 2026-08-02). Zwei Haken sprechen dagegen: Erstens **hängt die
Umschaltung am Betrachter des Lesers**, nicht am eigenen. Zweitens wird eine
ausgeblendete Ebene nur **unsichtbar**, nicht aus dem Umbruch genommen — es bleibt
ein Loch in Lösungshöhe stehen, auch im Ausdruck. Der Testaufbau liegt in
`klapptest/` (kein Build-Bestandteil).

**Fix:** `loesungen.lua` (im Makefile eingebunden) zieht jeden `<details>`-Block
aus dem Fließtext, hinterlässt bei der Aufgabe eine klickbare Sprungmarke und
hängt alle Lösungen als Abschnitt „Lösungen" ans Dokumentende, jeweils mit
Rücksprunglink. In Obsidian bleibt der Block unverändert klappbar — die Änderung
sitzt allein im LaTeX-Pfad.

Zwei Details der Umsetzung, die nicht offensichtlich sind:

- **Eigene ASCII-Anker statt Überschriften-Identifier.** pandoc erzeugt aus
  „Aufgabe A1.1 — Kühlmitteltemperaturanzeige" den Identifier
  `aufgabe-a1.1-kühlmitteltemperaturanzeige` — mit Umlaut. Der Filter setzt
  stattdessen eigene `\hypertarget{aufgabe-marke-N}{}`: reines ASCII und
  unabhängig davon, wie eine künftige pandoc-Version Identifier bildet.
- **Kein Anhang ohne Klappblöcke.** Der Filter gibt `nil` zurück, sobald er keinen
  `<details>`-Block gefunden hat. Notizen ohne Übungsteil bleiben unberührt, es
  entsteht kein leerer Abschnitt „Lösungen".
- **Hinsprung über `\hyperref[…]`, Rücksprung über `\hyperlink{…}`.** Der
  Unterschied ist kein Schönheitsfehler, sondern Notwendigkeit: Der Rücksprung
  zielt auf den *eigenen* `\hypertarget`-Anker, der Hinsprung dagegen auf den
  Anker, den **pandoc** um die Anhang-Überschrift setzt — und der hat sich
  zwischen den pandoc-Generationen geändert. pandoc 2.x schrieb
  `\hypertarget{id}{\subsection{…}\label{id}}`, pandoc 3.x nur noch
  `\subsection{…}\label{id}`. Ein `\hyperlink{id}` findet unter pandoc 3 also
  **kein Ziel mehr** — der Knopf sieht aus wie ein Link, tut aber nichts, ohne
  Fehler oder Warnung im Build. `\label{id}` schreiben beide Generationen,
  deshalb `\hyperref[id]{…}`.

  > Fallstrick beim Nachprüfen: Auf einem System mit pandoc 2 funktioniert die
  > `\hyperlink`-Fassung einwandfrei. Der Fehler zeigt sich nur dort, wo gebaut
  > wird — Version mit `pandoc --version` gegenprüfen, bevor man den Knopf für
  > heil hält.

  > Zweiter Fallstrick, teurer als der erste: **ein PDF aus der Zeit vor dem Fix
  > sieht exakt wie der Fehler aus.** Die `.pdf` im Root sind Artefakte; ändert
  > sich `loesungen.lua`, bleibt jedes zuvor gebaute PDF beim toten
  > `\hyperlink`-Ziel stehen. Vor jeder Fehlersuche am Filter also erst
  > `make <notiz>.pdf` und die Zeitstempel vergleichen (`ls -l`) — sonst
  > debuggt man ein Artefakt statt des Codes.

Das Kurzlabel des Knopfes („Lösung A1.1") stammt aus der letzten Überschrift über
dem Block, Muster `Aufgabe <Kennung>`. Passt das Muster nicht, nimmt der Filter die
laufende Nummer („Lösung 3") — die Überschrift der Aufgabe sollte also mit
`Aufgabe` beginnen.

Gegenprobe am fertigen PDF:

```bash
pdftotext -layout Klimaanlage_Rechnen_und_Pruefungsfragen.pdf - \
  | grep -c "zurück zur Aufgabe"        # = Anzahl der <details>-Blöcke
```

Das zählt nur, ob die Lösungen im Anhang stehen — **ob die Knöpfe auch springen,
sagt es nicht.** Ein Link ins Leere sieht im Text genauso aus wie ein heiler. Dafür
die Sprungziele direkt gegen die Zielnamen des PDF halten; die Ausgabe muss
`tote Links: keine` lauten:

```bash
python3 - Klimaanlage_Rechnen_und_Pruefungsfragen.pdf <<'PY'
import re, sys, zlib
d = open(sys.argv[1], 'rb').read()
roh = []
for m in re.finditer(rb'stream\r?\n', d):
    s = m.end()
    try: roh.append(zlib.decompress(d[s:d.find(b'endstream', s)]))
    except Exception: pass
j = b"\n".join(roh)
ziele = [m.group(1) for m in re.finditer(r'/Subtype\s*/Link[^>]*?/D\s*\(([^)]*)\)',
                                         j.decode('latin1'), re.S)]
namen = {n.decode('latin1') for b in re.finditer(rb'/Names\s*\[(.*?)\]', j + d, re.S)
         for n in re.findall(rb'\((.*?)\)', b.group(1))}
tot = sorted(set(ziele) - namen)
print(f"Links: {len(ziele)} | tote Links: {tot or 'keine'}")
PY
```

Genau hier trennen sich die beiden Fehlerbilder: Beim toten Knopf melden die
Knopf-Links `loesung-1 … loesung-N` als Ziel, während das PDF nur die von pandoc
vergebenen Anker `subsection*.N` kennt. Ist der Knopf heil, zeigen die Links selbst
auf `subsection*.N` — der Umweg über `\hyperref[…]` und das `\newlabel` der `.aux`
hat dann gegriffen.

