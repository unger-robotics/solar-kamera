# Solarhalter A03 für das Spelsberg GEOS-L 3030-18-o

Stand 22. Dezember 2026. Entwicklungsmuster auf Basis der bestehenden Schaltung A01, der Platzplanung A02 und der FreeCAD-Halterung. Keine Bestellung oder Freigabe zur Außenmontage.

## In welcher Reihenfolge vorgehen?

1. In der Datei **Einbau-und-Pruefung-A03.pdf** die Seiten 2 und 7 bei 100 % auf A4 ausgeben. Die Kontrollstrecken messen, Module und Klemmen auflegen und den realen Einbau prüfen.
2. **KiCad/Solar-A03.kicad_pro** in KiCad 10 öffnen. Lokale Symbol- und Footprintbibliotheken im Projektverzeichnis belassen. Schaltplan und Layout sind miteinander verknüpft. Für eine 3D-Ansicht der Standardbauteile ist zusätzlich die lokale KiCad-3D-Bibliothek erforderlich. Für die beiden Steckmodule zeigt das FreeCAD-Modell vereinfachte Hüllkörper.
3. Nur **Solar-A03-JLCPCB-Gerber.zip** für die unbestückte Platine verwenden. Herstellervorschau und Stückzahl kontrollieren. Der Ordner Doku enthält eine SMD-Positionsliste zur Kontrolle. THT-Bauteile und Module sind darin nicht enthalten. Es liegt kein Auftrag zur automatischen Bestückung vor.
4. **Stueckliste-A03.csv** ist UTF-8-kodiert und mit Semikolon getrennt. Die Spalte „Bereich“ trennt bestückte Teile, Stecker, externe Bauteile und Prüfmittel. Bei A1 und A2 die vorhandene Lieferung von Stiftleisten berücksichtigen. J1 bis J8 führen 23 Anschlusspositionen. Die Versorgung der Steuerung erfolgt separat über den USB-C-Anschluss am XIAO.
5. Die beiden PDF-Schablonen und die DXF-Dateien haben unterschiedliche Aufgaben. Die Leiterplatte kommt in die fest montierte Box. Der Sensor bewegt sich mit dem Träger. Die Multiplex-Grundplatte gehört zur Panelmechanik. Der Deckel, die Einführung der Leitungen und die Befestigung der Box sind separat auszulegen.

## Welche Schnittstelle hat sich geändert?

A03 setzt das Pololu-Modul direkt auf die Platine. Der ursprünglich für das separate Modul reservierte Bereich wird frei. Im alten A01/A02-Plan lag die Sicherung F1 hinter der Schnittstelle J4. Für A03 sind F1 und Q1 externe Geräte **vor J4**. Die verbindliche Schnittstelle zeigen Doku/Versorgung-A03-16zu9.svg und Doku/Klemmen-A03.csv.

- Motorzweig von der 12-V-Verteilung über F1 und Q1 an J4. Der Pololu-Treiber schaltet beide Leitungen zu J5.
- Steuerzweig von der 12-V-Verteilung über F2 und G1 an X7. Geregelte 5 V über USB-C an A1. Alle GND-Anschlüsse der Platine haben ein gemeinsames Potenzial. Den 5V-Stift von A1 nicht extern speisen.
- Bei 3,3 V am SLEEP-Eingang liegt die eingebaute Strombegrenzung des Pololu #4036 nach proportionaler Abschätzung bei etwa 1,3 A. Der tatsächliche Anlauf, das Abschalten und das thermische Verhalten müssen geprüft werden. Der Grenzwert ersetzt keine DC-Sicherung.
- J2 und J3 dienen zur Lastmessung. Das IMOU-Originalpanel bleibt mit der Kamera verbunden. Eine Messung des realen Kamera-Ladestroms ist in dieser Ausführung nicht vorgesehen.
- Es ist keine Firmware enthalten. Die A03-Hardware für V2/V3 enthält keine dedizierte Echtzeituhr. Für eine spätere Automatik wären eine verlässliche Zeitquelle und eine separat erprobte Sicherheitslogik erforderlich.

## Was enthält die mechanische Planung?

**CAD/GEOS-A03.FCStd** zeigt die Anordnung mit vereinfachten Platzhaltern. Die Gruppen für Deckel und Sensorbox sind ausgeblendet. Die STEP-Datei enthält die Hauptbox ohne Deckel und ohne die separate Sensorbox. Das Makro erzeugt das Freiraummodell erneut. Das Gehäuse ist kein maßgenauer Herstellerdatensatz. Kabelradien, Anschraubpunkte, Innenrippen und Wärmeabfuhr am realen Aufbau prüfen.

Die DXF-Konturen liegen in Millimetern vor. Für die manuelle Einstellung Wange 01 mit den vier Rastbohrungen verwenden. Das Fenster im Layer FENSTER_OPTION kann entfallen. Wange 02 mit Bogen ist eine getrennte Variante für Versuche mit einer zusätzlichen mechanischen Arretierung. Das ursprüngliche FreeCAD-Modell enthält nur die Rastform bzw. die motorisierte Variante. Die Bogenvariante ist ein neuer Vorschlag in 2D.

- KONTUR beschreibt die fertige Außenkante, BOHREN die kreisförmigen Durchbrüche.
- SENKUNG_OBEN und SENKUNG_UNTEN sind flache Zylindersenkungen. Nur mit der im PDF angegebenen Tiefe und nach Abgleich der Schraubenköpfe herstellen.
- V3_OPTION und V3_SENKUNG_OBEN werden nur für den passenden Antrieb verwendet. Die Datei 06 beschreibt ausschließlich die innere Öffnung der Frässchablone für das Sichtfenster.
- Die DXF-Dateien sind Fertigmaße ohne Werkzeugkorrektur. Keine ungeprüfte Übernahme als Maschinenprogramm. Die Wandstärken im Holz, der Lastfall bei Wind und die Eignung von Befestigung und Endanschlägen sind nicht freigegeben.

## Was wurde geprüft?

Pruefung enthält die lokalen KiCad-Berichte sowie den separaten Vergleich der Netzliste, Umrissdaten und Bohrungen. **Normen-A03.md** nennt die angewendeten Normen, den Stand der Umsetzung und die DRC-Regeln für den Fertiger. **Doku/Leiterplatte-A03-Masse-A4.pdf** ist die bemaßte Zeichnung im Maßstab 1:1. Die Maße liegen in der Platinendatei auf der Lage Dwgs.User. Präzisionsprüfung und Probeaufbau am realen Material bleiben erforderlich.

Die Standard-Footprints stammen aus der KiCad-Bibliothek. [KiCad Library License](https://www.kicad.org/libraries/license/). Die projektbezogenen Footprints für XIAO und Pololu sind eigene Steckleistenentwürfe. Die PDF-Unterlagen verlinken technische Quellen.
