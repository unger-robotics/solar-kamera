# Solarhalter für die IMOU AOV PT • FreeCAD A01

Wie lässt sich der Winkel verändern und der Hub prüfen?

1. In FreeCAD ab Version 1.0 die Datei Solarhalter-V1.FCStd oder Solarhalter-V3.FCStd öffnen. Die Dateien stehen auf 50°. Eine Makroausführung ist zum Öffnen und Verstellen unnötig.
2. Im Modellbaum **00 • Einstellung** anklicken. Im Reiter **Daten** unter **01 Stellung** die Eigenschaft **Neigung** ändern und mit Eingabe bestätigen. Bei Bedarf neu berechnen und die Ansicht einpassen.
3. Für V1 genau 30°, 50°, 55° oder 70° wählen. Die Rastung fährt nur im Modell mit. Zwischenwerte würden Schrauben in die Wangen setzen. Die 55°-Stellung nutzt den Radius 70 mm. Die drei übrigen Stellungen nutzen 100 mm.
4. In V3 sind alle Winkel von 30° bis 70° vorgesehen. **Gelenkabstand** gibt die Länge zwischen A und B an. **Auszug** ist der Weg ab 157 mm Einbaulänge. Der Nutzweg von 30° bis 70° beträgt 50,19 mm. „Auszug“ und „Nutzweg“ haben unterschiedliche Nullpunkte.
5. Einzelne Bauteile im Baum mit der Leertaste ausblenden. Die Wangen liegen in der Gruppe 01. Der Träger und das Panel liegen in 02. V3 hat zwei zusätzliche Gruppen für Gehäuse und Kolbenstange.

Die STEP-Dateien enthalten je einen festen 50°-Stand. In den FCStd-Dateien steuern native FreeCAD-Ausdrücke die Baugruppen. Die Einzelteile sind Volumenkörper ohne vollständige Skizzenhistorie. Die Quelldatei Solarhalter.FCMacro erzeugt beide Varianten erneut. Für andere Modulabmessungen PW, PH und PT im Kopf des Makros ändern und anschließend die Passung neu prüfen. Änderungen an Grundplatte oder Gelenkpunkten müssen auch in den zugehörigen Ausdrücken nachgeführt werden.

## Maße und Annahmen

Alle Längen in mm. X zeigt nach Osten, Y nach Norden und Z nach oben. Der Ursprung liegt unter der Drehachse auf der Unterseite der Grundplatte.

| Teil | CAD-Ansatz |
|---|---|
| Grundplatte | 308 × 326 × 15, vier Füße mit 8 Höhe |
| Träger | 224 × 175 × 9 |
| Wangen | 2 × 12 dick, innen 236 lichte Weite, runde Kontur mit Sichtfenster |
| Schwenkarme | 2 × 150 × 40 × 12, außen 224 breit, je Seite 6 Abstand zur Wange |
| O | (0 / 0 / 57), Achse Ø 8, Mitte 42 über Plattenoberseite |
| A | (0 / 240 / 57), fest |
| B | (0 / 80 cos β / 57 + 80 sin β), bewegt |
| Rastung | 2 × M6, Bohrungen Ø 6,5 |
| Panelhülle | 173,9 × 163,9 × 17,3 nach IMOU, Werte am vorhandenen Panel prüfen |
| Aktor | Modellhülle für 157 bis 257 Gelenkabstand, Gelenkbohrung Ø 4,25, Bolzen Ø 4 |

Die Achse sitzt 2 mm höher als im früheren Vorschlag mit 40 mm über der Grundplatte. Der Winkelbezug und die Rastbohrungen relativ zu O bleiben identisch. Die beiden Wangen besitzen im CAD eine eigene Außenkontur. Die frühere 1:1-Schablone kann die Rastlochmitten relativ zur Achse liefern. Die Kontur einschließlich Sichtfenster und die unteren Befestigungen richten sich nach dem neuen Modell.

## Was wurde geprüft?

FreeCAD 1.0.0 hat beide gespeicherten Dateien erneut geladen. Geprüft wurden die Trägerrotation und in V1 der passende Lochkreis, in V3 die Deckung der bewegten Gelenkmitte mit der Aktorachse. Bei den in Pruefstellungen.csv genannten Positionen ergab die Volumenprüfung keine Überschneidung zwischen den modellierten Gruppen. Teile innerhalb einer starren Gruppe wurden einmal bei 30° geprüft. Die 27° und 73° dienen ausschließlich zur Prüfung der Freiräume. Es handelt sich um Stichproben. Ein lückenloser Bewegungs-, Toleranz- oder Festigkeitsnachweis steht aus.

Der STEP-Rückimport ergab 77 Volumenkörper in V1 und 92 in V3. Solarzellen und Kontaktstreifen sind darin schematisch einzeln enthalten. Diese Zahlen sind keine Stücklistenmengen.

## Was muss am Original geklärt werden?

- Die zwei Auflagen unter dem Panel markieren Platzhalter. Den originalen Befestigungspunkt, Kabelausgang, Steckerschutz, freie Drehung und den Schwerpunkt am tatsächlichen Set aufnehmen. Das Panel selbst nicht anbohren.
- Das Gehäuse des Aktors, Schraubenköpfe, Muttern, Lager und Gewinde sind vereinfacht. Vor dem Bestellen eine Passprobe mit der Maßzeichnung des gewählten Aktors durchführen. Auf Seitenlast, Kabelbogen und Anfahrstrom achten.
- Endschalter, Nocken, mechanische Anschläge, Elektronik, Leitungen, Quetschschutz und Außenbefestigung sind im CAD noch nicht konstruiert. Vor Motorbetrieb Träger abstützen, Rastbolzen entfernen, Schutzvorrichtungen ergänzen und Endlagen sowie Nachlauf nachmessen.
- Für den Werkstattversuch ist die Grundplatte zu fixieren. Windlast, Werkstoffe, Lagerdimensionierung und Wandhalterung sind offen. Keine Montage über Verkehrsflächen auf Basis dieses Entwurfs.

## Technische Quellen

[IMOU-Datenblatt, Solarpanel auf Seite 3](https://static-website.imou.com/a845e032-b941-4ae0-8a30-15bb9c643f2e.pdf#page=3) · [Glideforce GF01-120510-1-66 bei Pololu](https://www.pololu.com/product/4463). Winkel, Aufnahmen, Lochkreise und Maßketten sind eigene Konstruktionsvorschläge.
