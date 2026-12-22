---
title: "Elektronik der Solarhalterung"
subtitle: "Platine A03, Gehäuse A02 und offene Auslegung"
date: 2026-12-22
tags: [solarkamera, elektronik, kicad]
---

# Elektronik der Solarhalterung

Für Platine und Klemmen gilt **A03**. A02 bleibt für Gehäuse, Kabelführung und Zusatzmaterial nötig. Der erste Tischversuch A01 ist durch A03 ersetzt und liegt nicht mehr bei. Wo A02 noch auf A01 verweist, gilt A03. „A3“ in den Dateinamen meint das Papierformat, nicht den Planstand.

| Stand | Inhalt | Gültigkeit |
|-------|--------------------------------|--------------------------------|
| A03 | Platine 100 × 90 mm für XIAO ESP32-S3, DRV8876 und INA226 | aktuell |
| A02 | Einbau im Spelsberg-Gehäuse, Versorgung, Kabel W1 bis W6 | gültig, außer Platinenfläche im Einbauplan |

KiCad meldet für A03 weder im Schaltplan noch im Layout Fehler. Gebaut, unter Last geprüft oder vom Fertiger bestätigt ist die Platine nicht. Firmware gibt es noch keine.

## Was sich mit A03 geändert hat

- Der Motortreiber Pololu #4036 steckt direkt auf der Platine.
- **Sicherung F1 und Trennschalter Q1 sitzen jetzt extern vor J4.** In A01 lagen sie dahinter. Das Versorgungsblatt A02 ist daran angepasst.
- Der XIAO wird nur über USB-C gespeist. Den 5V-Pin nicht extern versorgen.
- J2 und J3 dienen dem Prüfkreis aus [V2](IMOU-Bauleitfaden.md#v2-winkel-und-leistung-messen). Panel und Kamera behalten ihr Originalkabel.
- Die Strombegrenzung des Treibers liegt bei 3,3 V an SLEEP rechnerisch bei etwa 1,3 A. Sie ersetzt keine Sicherung.

## Klemmen

| Klemme | Leitung | Pin 1 | Pin 2 | Pin 3 | Pin 4 |
|--------|---------|-------|-------|-------|-------|
| J1, Neigungssensor | W6 | 3V3 | GND | SDA | SCL |
| J2, Laborquelle | – | +5 V | GND | | |
| J3, Prüflast | – | Last + | GND | | |
| J4, Motorversorgung | W1 über F1, Q1 | +12 V | GND | | |
| J5, Motor | W2 | OUT1 | OUT2 | | |
| J6, Endlage S3 steiler | W3 | D0 | IN1 | D9 | GND |
| J7, Endlage S4 flacher | W4 | D1 | IN2 | D10 | GND |
| J8, Taster | W5 | S1 steiler | S2 flacher | GND | |

Pin 1 hat ein quadratisches Lötauge. Die Zählrichtung wechselt je nach Platinenkante, sie steht auf Blatt 03 von [Einbau-und-Pruefung-A03.pdf](elektronik/A03-platine/Einbau-und-Pruefung-A03.pdf).

## Gehäuse

| Teil | Bestellnummer | Preis |
|------------------------------|--------------------|---------:|
| [Spelsberg GEOS-L 3030-18-o](https://www.spelsberg.de/industrieleergehaeuse/bis-40-x-50-cm-flexibel/70043301/), Steuerbox | 70043301 | 85,00 € |
| [Spelsberg GEOS MPI-3030](https://www.spelsberg.de/industrieleergehaeuse/bis-40-x-50-cm-flexibel/72000301/), Montageplatte | 72000301 | 23,63 € |
| [BOX4U PC 200600 5U](https://www.conrad.de/de/p/box4u-pc-200600-5u-5u200600-outdoor-gehaeuse-65-x-50-x-35-polycarbonat-lichtgrau-ral-7035-1-st-2266359.html), Sensorbox | Conrad 2266359 | 5,49 € |
| **Summe ohne Versand und Zubehör** | | **114,12 €** |

- Die Steuerbox sitzt fest neben der Drehachse, außerhalb des Schwenkbereichs. Außen misst sie 300 × 300 × 180 mm, innen 271 × 271 × 158 mm.
- Der Neigungssensor sitzt in der kleinen Box auf dem beweglichen Träger.
- Die Schutzarten IP66, IP67 und IP69 gelten für das geschlossene Leergehäuse. Nach dem Einbau der Verschraubungen ist die Dichtheit neu zu prüfen.
- Gebohrt wird nur die herausgenommene Montageplatte, vier Löcher Ø 3,4 mm nach Blatt 02.

## Offen

- **Sicherungen F0, F1, F2:** Werte nach Leitung, Anlaufstrom und Abschaltvermögen festlegen. Der Wert T 1 A für F1 aus A01 war nur ein vorläufiger Ansatz.
- **Trennschalter Q0 und Q1:** für Gleichstrom auswählen, Q0 zweipolig.
- **12-V-Quelle G0:** Strombedarf mit Motoranlauf und Wandler G1 prüfen.
- **Zeitquelle für V4:** A03 hat keine Echtzeituhr.
- **Vor einer Platinenbestellung** Module und Klemmen auf Blatt 07 auflegen und die Vorschau des Fertigers prüfen.

## Dateien

| Datei | Inhalt |
|--------------------------------|------------------------------------|
| **A03** | |
| [Einbau-und-Pruefung-A03.pdf](elektronik/A03-platine/Einbau-und-Pruefung-A03.pdf) | Bohrbild, Klemmen, Bestückung, Erstinbetriebnahme |
| [Stueckliste-A03.csv](elektronik/A03-platine/Stueckliste-A03.csv) | Teile für Platine, Gehäuse und Prüfmittel |
| [Solar-A03-JLCPCB-Gerber.zip](elektronik/A03-platine/Solar-A03-JLCPCB-Gerber.zip) | Fertigungsdaten für die unbestückte Platine |
| [Start.md](elektronik/A03-platine/Start.md) | Reihenfolge, Schnittstellen und Grenzen des Stands A03 |
| [KiCad](elektronik/A03-platine/KiCad) | Schaltplan, Platine und Bibliotheken für KiCad 10 |
| [CAD](elektronik/A03-platine/CAD) | FreeCAD-Modell des Gehäuses mit Platine, STEP, Makro |
| [DXF](elektronik/A03-platine/DXF) | Konturen der Holzteile |
| [Doku](elektronik/A03-platine/Doku) | Stromlaufplan als [PDF](elektronik/A03-platine/Doku/Stromlaufplan-A03-A3.pdf) und [SVG](elektronik/A03-platine/Doku/Stromlaufplan-A03-A3.svg), [Maßzeichnung 1:1](elektronik/A03-platine/Doku/Leiterplatte-A03-Masse-A4.pdf), [Versorgung](elektronik/A03-platine/Doku/Versorgung-A03-16zu9.svg), [Klemmen](elektronik/A03-platine/Doku/Klemmen-A03.csv), Kupferlagen |
| [Pruefung](elektronik/A03-platine/Pruefung) | Berichte zu ERC, DRC und Netzvergleich |
| [Normen-A03.md](elektronik/A03-platine/Normen-A03.md) | Angewendete Normen, Stand der Umsetzung, Regeln für den Fertiger |
| **A02** | |
| [Outdoor-Plaene-A02.pdf](elektronik/A02-gehaeuse/Outdoor-Plaene-A02.pdf) | [Übersichts-](elektronik/A02-gehaeuse/01-Uebersichtsplan.svg), [Einbau-](elektronik/A02-gehaeuse/02-Einbauplan.svg) und [Funktionsplan](elektronik/A02-gehaeuse/03-Funktionsplan.svg) |
| [Versorgung-A02.pdf](elektronik/A02-gehaeuse/KiCad/Versorgung-A02.pdf) | Versorgung und Leitungsplan, auch als [SVG](elektronik/A02-gehaeuse/KiCad/Versorgung-A02.svg), KiCad-Projekt daneben |
| [Material-und-Kabel.csv](elektronik/A02-gehaeuse/Material-und-Kabel.csv) | Gehäuse, Zubehör und Kabel |
| [Liesmich.md](elektronik/A02-gehaeuse/Liesmich.md) | Einbau, Dichtheit und offene Prüfungen |
| **Gehäuse** | |
| [Datenblatt GEOS-L 3030-18-o](https://www.spelsberg.de/industrieleergehaeuse/bis-40-x-50-cm-flexibel/70043301/) | Maße, Werkstoff und Schutzart |
