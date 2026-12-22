# Solarkamera IMOU AOV PT

Verstellbare Halterung für das 5-W-Solarpanel einer Außenkamera, vom Multiplexbrett mit vier Rasten bis zum Linearantrieb, der dem Sonnenstand folgt. Das Repository enthält CAD-Modelle, Bohrschablonen im Maßstab 1:1, eine KiCad-Platine und einen Bauleitfaden.

> [!IMPORTANT]
> **Entwurf für einen Tischversuch, Stand 22. Dezember 2026.** Gebaut und gemessen ist noch nichts. Die Platine ist nicht gefertigt, eine Firmware gibt es nicht, und für die Außenmontage liegt keine Freigabe vor.

![Halterung mit Rastung von Hand (V1) und mit Linearantrieb (V3), CAD-Ansicht](halterung/Solarhalter-3D.svg)

## Worum geht es?

Die Kamera IMOU AOV PT 3K soll das ganze Jahr mit Solarstrom laufen, an einem Standort bei 51° N. Kritisch ist der Winter: Am 21. Dezember steht die Sonne mittags nur 15,6° hoch, das Panel müsste dafür mit rund 74° fast senkrecht stehen. Im Juni wären 28° ideal.

Die Halterung rastet deshalb bei 30°, 50°, 55° und 70° ein. Wer nicht umstellen will, wählt 55°. Einstellplan und Rechnung stehen in [halterung.md](halterung.md).

Ob ein Motor mehr Energie bringt, als er verbraucht, ist offen. Der Bauleitfaden zeigt, [wie sich das messen lässt](IMOU-Bauleitfaden.md#lohnt-sich-die-nachführung).

## Ausbaustufen

Jede Stufe baut auf der vorigen auf. V1 funktioniert ohne Elektronik.

| Stufe | Ziel | Was vorliegt | Was fehlt |
|---|---|---|---|
| V1 | Neigung von Hand in vier Rasten einstellen | FreeCAD-Modell, Schablonen 1:1, DXF | Probeaufbau, Panel vermessen |
| V2 | Winkel und elektrische Leistung messen | Schaltplan und Platine A03, Prüfablauf | Platine, Aufbau, Firmware |
| V3 | Neigung mit einem 12-V-Linearantrieb verstellen | FreeCAD-Modell, Platine A03, Gehäuseplanung A02 | Sicherungen, Endlagen, Firmware |
| V4 | Neigung nach Datum, Uhrzeit und Sonnenstand nachführen | Rechenmodell in Python | Zeitquelle, Firmware |

## Elektronik

<img src="elektronik/A03-platine/Doku/Platine-A03.png" alt="Platine A03 von oben, gerendert in KiCad, ohne Bauteile" width="420">

Die Platine A03 misst 100 × 90 mm und hat zwei Lagen. Sie trägt drei Funktionsblöcke:

- **Steuerung:** Seeed XIAO ESP32-S3, versorgt über USB-C
- **Motor:** Treibermodul Pololu #4036 mit DRV8876 für den Linearantrieb, mit Anschlüssen für Endlagen und Taster
- **Messung:** INA226 mit 20-mΩ-Shunt für einen Prüfkreis, dazu ein Anschluss für den Neigungssensor ADXL345

KiCad meldet im Schaltplan (ERC) und im Layout (DRC) keine Fehler. Kamera und Originalpanel bleiben über ihr eigenes Kabel verbunden und haben keine Verbindung zur Platine.

Zum Ansehen: [Stromlaufplan](elektronik/A03-platine/Doku/Stromlaufplan-A03-A3.pdf), [Maßzeichnung 1:1](elektronik/A03-platine/Doku/Leiterplatte-A03-Masse-A4.pdf), [Stückliste](elektronik/A03-platine/Stueckliste-A03.csv), [Übersichtsplan der Außenanlage](elektronik/A02-gehaeuse/01-Uebersichtsplan.svg). Alles Weitere steht in [elektronik.md](elektronik.md).

## Sonnenstand berechnen

Das Rechenmodell für V4 braucht nur Python ab Version 3.9 und steuert keine Hardware:

```bash
python3 bauleitfaden/Sonnenstand.py --test
python3 bauleitfaden/Sonnenstand.py 2026-12-21T12:18:00+01:00
```

Der zweite Aufruf liefert für den Mittag der Wintersonnenwende:

```text
51.0° N, 10.0° O | 2026-12-21T11:18:00+00:00 | Höhe 15.58° | Azimut 180.04°
Rechenwert β = 70.00° | Bolzenabstand L = 225.54 mm
Reines Rechenmodell. Keine Ansteuerung von Hardware.
```

Der Winkel ist auf den Verstellbereich von 30° bis 70° begrenzt. `L` ist die Länge des Linearantriebs zwischen den Gelenken. Den eigenen Standort in `BREITE` und `LAENGE` am Anfang der Datei eintragen.

## Nachbauen

1. **Zuerst die Originalhalterung testen.** Den Akkustand mehrere Tage notieren, im Dezember möglichst bei 70° Neigung. Bleibt der Akku ausreichend geladen, ist die eigene Halterung vor allem ein Mechatronikprojekt.
2. **Eigenes Set prüfen.** Typenschilder von Kamera und Panel fotografieren, Außenmaße, Haltepunkte, Kabelabgang, Masse und Schwerpunkt aufnehmen. Das Panel selbst nicht anbohren.
3. **V1 bauen.** Die [Schablonen](halterung/Multiplex-Schablonen-A03.pdf) mit 100 % drucken, die 100-mm-Kontrollstrecke nachmessen und nach dem [Bauleitfaden](IMOU-Bauleitfaden.md#v1-rastung) arbeiten. Das Werkzeug steht in [werkzeug.md](werkzeug.md).
4. **Elektronik erst danach.** Vor einer Bestellung [Start.md](elektronik/A03-platine/Start.md) lesen und Module und Klemmen auf die Druckvorlage legen.

FreeCAD 1.0 öffnet die Modelle, KiCad 10 den Schaltplan und die Platine.

## Wo steht was?

| Notiz | Inhalt | Anlagen |
|---|---|---|
| [kamera.md](kamera.md) | Technische Daten, SIM und Tarif, App, Widersprüche zwischen den Datenblättern | nur verlinkt |
| [halterung.md](halterung.md) | Ausrichtung, Winkel im Jahresverlauf, gültige Maße der Halterung | [halterung/](halterung/) |
| [IMOU-Bauleitfaden.md](IMOU-Bauleitfaden.md) | Bau und Prüfung der Stufen V1 bis V4, Quellen Q1–Q20 | [bauleitfaden/](bauleitfaden/) |
| [elektronik.md](elektronik.md) | Platine A03, Gehäuse A02, offene Auslegung | [elektronik/](elektronik/) |
| [werkzeug.md](werkzeug.md) | Einkaufsliste, Messen, Sägen, Fräsen | [werkzeug/](werkzeug/) |

Datenblätter und Anleitungen der Hersteller liegen nicht im Repository. Quellen und Prüfsummen stehen in [VEROEFFENTLICHUNG.md](VEROEFFENTLICHUNG.md).

## Offene Punkte

| Thema | Zu klären |
|---|---|
| Panelspannung | Die Datenblätter nennen 6 V oder 5 V. Maßgeblich ist das Typenschild. |
| Mobilfunk | ALDI TALK am Montageort testen, SIM-Format, PIN-Abfrage und Datenvolumen klären. |
| Stichsäge | Genaues Modell der Bosch 12 V bestimmen. Davon hängen Sägeblatt und Führung ab. |
| Mechanik | Windlast, Lagerung, Wandhalterung und Panelaufnahme sind nicht ausgelegt. |
| Elektrik | Sicherungswerte, Leitungsquerschnitte und Trennschalter sind nicht festgelegt. |
| Software | Es gibt keine ESP32-Firmware. Platine A03 hat keine Echtzeituhr. |

## PDF erzeugen

`make` im Hauptordner erzeugt aus jeder Notiz ein PDF. `README.md`, `VEROEFFENTLICHUNG.md` und die Unterordner bleiben außen vor. Jede Notiz braucht einen `title` im Frontmatter, sonst bricht der Lauf ab.

`make tafeln` erzeugt die drei Sammel-PDFs neu aus den SVG-Tafeln in `bauleitfaden/tafeln/`, `halterung/` und `elektronik/A02-gehaeuse/`. Alle SVG haben das Format 16:9 und passen sich der Fenstergröße an.

Nötig sind pandoc, XeLaTeX (TeX Live mit `siunitx`), Python 3 und `rsvg-convert`. Die Schriften liegen in `latex/fonts/`. Hinweise zu Fehlern stehen in [latex/BUILD-HINWEISE.md](latex/BUILD-HINWEISE.md).

## Lizenz

Hardware und Dokumentation stehen unter der [CERN-OHL-S-2.0](LICENSES/CERN-OHL-S-2.0.txt), Skripte und Satzvorlage unter der [MIT-Lizenz](LICENSES/MIT.txt). Ausnahmen für Logo, QR-Code und Schriften nennt [LICENSE](LICENSE).

Privates Lernprojekt ohne Verbindung zu IMOU oder den anderen genannten Herstellern.
