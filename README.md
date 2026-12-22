# Solarkamera IMOU AOV PT

Eine IMOU AOV PT 3K soll ganzjährig mit Solarstrom laufen, an einem Standort bei 51° N. Dazu gehört eine Panelhalterung mit vier festen Neigungen, die sich schrittweise um Messtechnik, Motor und Sonnenstandsberechnung erweitern lässt.

**Stand 22. Dezember 2026:** Alle Unterlagen sind Entwürfe für einen Tischversuch. Die Elektronik ist nicht in Betrieb genommen, am realen Panel wurde nichts gemessen, und für die Außenmontage gibt es keine Freigabe.

![Halterung mit Rastung von Hand (V1) und mit Linearantrieb (V3), CAD-Ansicht](halterung/Solarhalter-3D.svg)

Privates Lernprojekt ohne Verbindung zu IMOU oder den anderen genannten Herstellern.

## Wo steht was?

| Notiz | Inhalt | Anlagen |
|---|---|---|
| [kamera.md](kamera.md) | Technische Daten, SIM und Tarif, App, Widersprüche zwischen den Datenblättern | nur verlinkt |
| [halterung.md](halterung.md) | Ausrichtung, Winkel im Jahresverlauf, gültige Maße der Halterung | [halterung/](halterung/) |
| [IMOU-Bauleitfaden.md](IMOU-Bauleitfaden.md) | Bau und Prüfung der Stufen V1 bis V4, Quellen Q1–Q20 | [bauleitfaden/](bauleitfaden/) |
| [elektronik.md](elektronik.md) | Platine A03, Gehäuse A02, offene Auslegung | [elektronik/](elektronik/) |
| [werkzeug.md](werkzeug.md) | Einkaufsliste, Messen, Sägen, Fräsen | [werkzeug/](werkzeug/) |

Datenblätter und Anleitungen der Hersteller liegen nicht im Repository. Quellen und Prüfsummen stehen in [VEROEFFENTLICHUNG.md](VEROEFFENTLICHUNG.md).

## Ausbaustufen

| Stufe | Ziel | Was vorliegt |
|---|---|---|
| V1 | Neigung von Hand in vier Rasten einstellen | FreeCAD-Modell, Schablonen im Maßstab 1:1, DXF |
| V2 | Winkel und elektrische Leistung messen | Schaltplan und Platine A03, Prüfablauf |
| V3 | Neigung mit einem 12-V-Linearantrieb verstellen | FreeCAD-Modell, Platine A03, Gehäuseplanung A02 |
| V4 | Neigung nach Datum, Uhrzeit und Sonnenstand nachführen | Rechenmodell in Python, noch keine Firmware |

## Nächste Schritte

1. Akkustand mit der Originalhalterung über mehrere Tage notieren, im Dezember möglichst bei 70° Neigung. Bleibt der Akku bei normaler Nutzung ausreichend geladen, ist die eigene Halterung vor allem ein Mechatronikprojekt.
2. Verstellbereich der Originalhalterung prüfen.
3. Typenschilder von Kamera und Panel fotografieren. Außenmaße, Haltepunkte, Kabelabgang, Masse und Schwerpunkt aufnehmen.
4. Erst danach V1 zuschneiden.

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
