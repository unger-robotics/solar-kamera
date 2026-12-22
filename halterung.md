---
title: "Halterung für das Solarpanel"
subtitle: "Ausrichtung, Winkel und Maße für einen Standort bei 51° N"
date: 2026-12-22
tags: [solarkamera, halterung, solar]
---

# Halterung für das Solarpanel

Das Panel zeigt nach Süden und steht je nach Jahreszeit auf 30°, 50° oder 70°. Wer nicht umstellen will, wählt ganzjährig 55°. Alle Winkel gelten zur Waagerechten: 0° liegt flach, 90° steht senkrecht.

## Einstellplan

| Ab | Neigung |
|---------------------|--------:|
| 1. März | 50° |
| 1. Mai | 30° |
| 1. September | 50° |
| 1. November | 70° |
| ganzjährig fest | 55° |

Der [SAENA-Leitfaden](https://www.saena.de/download/broschueren/BEE_Leitfaden_Photovoltaik.pdf) (Seite 28) nennt für den höchsten Jahresertrag Süden und rund 30°, für bessere Wintererträge einen steileren Winkel. Die Kamera braucht den Strom vor allem im Winter, deshalb liegt die feste Stellung mit 55° etwas über dem Breitengrad von rund 51°. Einstellplan und Rastwinkel sind eigene Vorschläge.

## Ausrichten

- Gerechnet ist für einen Standort bei 51° N. Die Vorderseite zeigt geografisch nach Süden (180°).
- Die Drehachse liegt waagerecht von Ost nach West, die Nordkante des Panels liegt höher als die Südkante.
- Den Neigungsmesser in Steigungsrichtung an eine Rahmenkante legen, die parallel zur Solarfläche verläuft.
- Den Kompass von Stahl, Motoren und Magneten fernhalten. Wenn möglich geografischen Norden einstellen.
- Schatten durch Dachkante, Geländer und Bäume morgens, mittags und nachmittags prüfen. Anzustreben sind mindestens zwei Stunden direkte Sonne am Tag.

## Warum diese Winkel?

Mittags trifft die Sonne senkrecht auf das Panel, wenn die Neigung $\beta$ die Sonnenhöhe $h$ zu 90° ergänzt:

$$
\beta = 90^\circ - h
$$

| Stichtag | Sonnenhöhe mittags | Rechnerisch ideal | Rastung |
|---------------|-------------------:|------------------:|--------:|
| 20. März | 39,0° | 51,0° | 50° |
| 21. Juni | 62,4° | 27,6° | 30° |
| 22. September | 39,0° | 51,0° | 50° |
| 21. Dezember | 15,6° | 74,4° | 70° |

Gemeint ist der Sonnenmittag, der selten auf 12 Uhr Ortszeit fällt. Der Tagesertrag hängt zusätzlich von Bewölkung, Streulicht und Verschattung ab.

Auf ein paar Grad kommt es nicht an. Der direkte Strahlungsanteil sinkt nur mit dem Kosinus der Abweichung $\alpha$:

$$
P = P_{\mathrm{max}} \cdot \cos(\alpha)
$$

| Abweichung | Verbleibender direkter Anteil |
|-----------:|------------------------------:|
| 5° | 99,6 % |
| 10° | 98,5 % |
| 15° | 96,6 % |
| 20° | 94,0 % |
| 30° | 86,6 % |
| 45° | 70,7 % |

Bei 70° im Dezember fehlen mittags 4,4° zum Ideal. Es bleiben 99,7 % des geometrischen Maximums. Über Wirkungsgrad und Tagesertrag sagt das nichts aus.

## Gültige Maße

Maßgeblich sind die [Multiplex-Schablonen A03](halterung/Multiplex-Schablonen-A03.pdf). Sie folgen dem FreeCAD-Modell.

| Bauteil | Maß in mm | Menge | Blatt |
|------------------------------|--------------------|------:|--------|
| Grundplatte | 308 × 326 × 15 | 1 | 06–10 |
| Wange mit Rastbohrungen | 159 × 162 × 12 | 2 | 02 |
| Schwenkarm | 150 × 40 × 12 | 2 | 04 |
| Panelträger | 224 × 175 × 9 | 1 | 05 |

- **Drehachse O:** Ø 8 mm in Bohrungen Ø 8,5 mm. In der Wange 25 mm von links und 42 mm von unten.
- **Rastlöcher:** Ø 6,5 mm für M6. Bei 30°, 50° und 70° auf Radius 100 mm, bei 55° auf Radius 70 mm.
- **Löcher im Schwenkarm:** 25, 95 und 125 mm ab der linken Kante, auf halber Höhe.
- **Außenbogen der Wange:** Radius 120 mm um O.
- **Material:** für draußen Multiplex mit ausdrücklicher Außeneignung, etwa EN 636-3. Kanten und Bohrungen versiegeln.

> [!warning] Ältere Maße nicht verwenden
>
> Der erste Entwurf nannte Wangen von 165 × 165 mm und eine Achse 40 mm über der Unterkante. Das Lochbild relativ zu O ist gleich geblieben, die Außenmaße und die Achshöhe nicht. Die Tafeln 03 und 04 im Bauleitfaden zeigen noch die alte Wange.

**Alternative mit Bogennut:** Blatt 03 zeigt eine Wange mit 8 mm breiter Nut von 30° bis 70° statt der Rastlöcher. Die Nut hält keine Last und braucht eine eigene Arretierung. Nicht mit Rastlöchern oder Sichtfenster kombinieren.

**Frühere Idee in Aluminium:** Grundplatte 3 mm, Trägerplatte 2 bis 3 mm, Edelstahlscharnier, zwei Viertelkreissegmente, M6-Sterngriffschrauben und Verstellbereich 20° bis 80°. Dafür gibt es keine Zeichnungen.

## Dateien

| Datei | Inhalt |
|----------------------------|--------------------------------------|
| [Multiplex-Schablonen-A03.pdf](halterung/Multiplex-Schablonen-A03.pdf) | Schablonen im Maßstab 1:1, Blatt 06 als Übersicht in 1:2 |
| [Solarhalter-Ansichten.pdf](halterung/Solarhalter-Ansichten.pdf) | Ansichten von V1 und V3, Hub des Antriebs |
| [Solarhalter-3D.svg](halterung/Solarhalter-3D.svg) | 3D-Ansicht von V1 und V3 |
| [Solarhalter-Gelenke.svg](halterung/Solarhalter-Gelenke.svg) | Länge des Antriebs je Neigung |
| [Solarhalter-V1.FCStd](halterung/Solarhalter-V1.FCStd), [STEP](halterung/Solarhalter-V1.step) | Modell V1 mit Rastung |
| [Solarhalter-V3.FCStd](halterung/Solarhalter-V3.FCStd), [STEP](halterung/Solarhalter-V3.step) | Modell V3 mit Linearantrieb |
| [Solarhalter.FCMacro](halterung/Solarhalter.FCMacro) | Makro, erzeugt beide Modelle |
| [Pruefstellungen.csv](halterung/Pruefstellungen.csv) | Geprüfte Stellungen und Freiräume |
| [Liesmich.md](halterung/Liesmich.md) | Bedienung, Maße und Annahmen der Modelle |

Die DXF-Konturen liegen unter [elektronik/A03-platine/DXF](elektronik/A03-platine/DXF). Beim Drucken der Schablonen 100 % ohne Seitenanpassung wählen und die 100-mm-Kontrollstrecke nachmessen.

## Noch zu klären

- Reicht der Verstellbereich der [Originalhalterung](https://manuals.plus/m/5e2844f150ffee50b2fd4c3068b49caf049072017c8b1630ac70838a7ed5bce3) schon aus?
- Haltepunkte, Kabelabgang und Schwerpunkt am echten Panel aufnehmen. Das Panel selbst nicht anbohren.
- Windlast, Lagerung, Endanschläge und Wandbefestigung sind nicht ausgelegt.

Quellen zu Standort, Sonnenstand und Geometrie stehen im [Bauleitfaden](IMOU-Bauleitfaden.md#quellen) unter Q7 bis Q9, Q16 und Q17.
