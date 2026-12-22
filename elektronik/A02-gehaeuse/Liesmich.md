# Wie lässt sich die IMOU-Solarsteuerung draußen unterbringen?

**Entwurf A02 • Standort bei 51° N • 22. Dezember 2026**

## Welche Teile kommen in welche Box?

Für die fest montierte Steuerung ist das Spelsberg GEOS-L 3030-18-o vorgesehen. Es bietet Reserve für Verdrahtung, Tragschiene, den 12-V-auf-5-V-Wandler und den Motortreiber. Der Hersteller nennt für das geschlossene Leergehäuse IP66, IP67 und IP69, UV-Beständigkeit und Einsatz im ungeschützten Außenbereich. Die Außenmaße betragen 300 × 300 × 180 mm, innen sind 271 × 271 × 158 mm angegeben. Das Leergehäuse wiegt 1,92 kg. Es erhält eine eigene feste Wandhalterung nahe der Drehachse und außerhalb des Schwenkbereichs.

Der ADXL345 muss sich mit dem Träger bewegen. Dafür ist eine zweite kleine Box vorgesehen. Sie kommt auf die Rückseite des Trägers, möglichst nah an die Achse, mit Abstand zu Lager, Gelenk B und Antrieb. Die konkrete Lage ist am Aufbau zu ermitteln. Die Zusatzmasse einschließlich Leitung in die Kraftrechnung aufnehmen und die Winkelmessung neu kalibrieren. Der Motor, beide Endschalter und die Taster bleiben außerhalb der Steuerbox und benötigen jeweils geeigneten Witterungsschutz. Für die Kamera bleibt das Originalkabel zwischen IMOU-Panel und Kamera unangetastet.

| Teil und Bestellnummer | Beispielangebot | Angezeigter Einzelpreis |
|---|---|---:|
| [Spelsberg GEOS-L 3030-18-o, 70043301](https://www.spelsberg.de/industrieleergehaeuse/bis-40-x-50-cm-flexibel/70043301/) | [Elektro4000](https://www.elektro4000.de/Industriebedarf/Schaltschraenke-leer/Spelsberg-Leergehaeuse-GEOS-L-3030-18-o%3A%3A1329101.html) | 85,00 € |
| [Spelsberg GEOS MPI-3030, 72000301](https://www.spelsberg.de/industrieleergehaeuse/bis-40-x-50-cm-flexibel/72000301/) | [Elektro4000](https://www.elektro4000.de/Elektroinstallations-Systeme/Schaltanlagen-und-Verteiler/Montageplatten-fuer-Verteilergehaeuse/Spelsberg-Montageplatte-GEOS-MPI-3030%3A%3A1293673.html) | 23,63 € |
| BOX4U PC 200600 5U, 65 × 50 × 35 mm, IP66 | [Conrad 2266359](https://www.conrad.de/de/p/box4u-pc-200600-5u-5u200600-outdoor-gehaeuse-65-x-50-x-35-polycarbonat-lichtgrau-ral-7035-1-st-2266359.html) | 5,49 € |
| **Zwischensumme der drei Artikel** | **Ohne Versand, Befestiger und elektrische Bauteile** | **114,12 €** |

Der Platz für die Sensorplatine in der kleinen Box muss einschließlich Verschraubung und Leitungsbogen am Original geprüft werden. Die Typenbezeichnung IP66 der Sensorbox deckt zeitweiliges Eintauchen nicht ab. Auch die Steuerbox ist für eine Wandmontage oberhalb von stehendem Wasser vorgesehen.

## Welche Datei dient welchem Zweck?

- **Outdoor-Plaene-A02.pdf** und die drei SVGs daneben zeigen die Systemgrenzen, die Einteilung der Montageplatte, die sechs Leitungen und die Bewegungslogik.
- **Das Gehäusemodell** liegt mit der aktuellen Platine unter [../A03-platine/CAD](../A03-platine/CAD). In FreeCAD blendet die Leertaste die Gruppen 05 für den Deckel und 06 für die separate Sensorbox ein.
- **KiCad/Versorgung-A02.kicad_pro** ist ein eigenständiges, in KiCad 10 bearbeitbares Ergänzungsblatt. Die dazugehörigen Bibliotheksdateien im gleichen Verzeichnis belassen. PDF und SVG des Blatts liegen daneben. Das Blatt ist an die Platine A03 angepasst: Der Motorzweig führt über F1 und Q1 an J4, der Wandlerzweig über F2 und G1 an X7. Der Stromlaufplan der Platine ist [Stromlaufplan-A03-A3.pdf](../A03-platine/Doku/Stromlaufplan-A03-A3.pdf).
- **Material-und-Kabel.csv** enthält die drei Preisbeispiele, Zusatzteile und offene Auswahlpunkte. Der Plan ist eine Vorplanung für Kleinspannung. Weder Leiterplattenlayout noch Software sind Bestandteil dieses Stands.

## Wie wird die Versorgung aufgebaut?

1. Eine externe geregelte 12-V-Schutzkleinspannungsquelle G0 versorgt den Aufbau. Ihr Ausgang benötigt Leitungsschutz F0 nahe an der Quelle und den zugänglichen zweipoligen DC-Lasttrennschalter Q0. Keine Netzspannung innerhalb des geplanten Gehäuses. Bei Versorgung aus Akku oder Netzteil muss das Abschaltvermögen zum möglichen Kurzschlussstrom passen.
2. W1 führt zum Verteilungspunkt in der Box. Der Motorzweig geht von dort über F1 und Q1 an J4 und auf der Platine A03 weiter über A2 zu M1. F1 und Q1 müssen vor J4 sitzen, die Platine selbst hat keine Sicherung. Der zweite Zweig führt über F2 zu G1. Der Motorstrom darf nicht über den 5-V-Ausgang fließen.
3. Der vorgeschlagene MEAN WELL DDR-15G-5 nimmt 9 bis 36 V Gleichspannung auf und liefert nominal 5 V bei bis zu 3 A. Er sitzt auf einer waagerechten TS-35-Schiene, Eingang unten und Ausgang oben. Laut Einbauhinweisen 40 mm oberhalb, 20 mm unterhalb und je 5 mm seitlich frei halten. Den Temperatureinfluss im geschlossenen Gehäuse prüfen. Die tatsächliche thermische Belastung hängt vom Aufbau ab.
4. X7 steht für einen geeigneten geschützten 5-V-USB-Versorgungsanschluss mit passendem Kabel zum XIAO. Vor dem Anstecken Spannung und Polarität kontrollieren. Die Schaltung legt den Wandlerausgang minus an die gemeinsame Masse, damit die Treiberlogik einen definierten Bezug hat. Damit besteht keine galvanische Trennung zwischen den Zweigen. Keine parallele Einspeisung aus dem PC.
5. Die Leitungsquerschnitte, Sicherungswerte und der Schaltertyp sind erst nach Festlegung von Leitungslänge, Stromquelle, Last und Anlaufstrom zu bestimmen. Der in A01 genannte F1-Wert ist vorläufig. Für F2 nennt das DDR-Handbuch für DDR-15G einen trägen 3,15-A-Sicherungstyp. Dies ersetzt die Auslegung des konkreten DC-Kreises nicht.
6. J2 und J3 bleiben im Außenbetrieb frei. Der INA226 kann in dieser Fassung keine Kamera- oder Gesamtladeleistung messen. Ein Messadapter für den Kameraanschluss erfordert die genaue elektrische und mechanische Prüfung des vorhandenen IMOU-Sets.

## Was muss vor dem Bohren geprüft werden?

- Die sechs Kabel W1 bis W6 sind ein Belegungsvorschlag mit separater Bedienstelle für S1 und S2. W3 und W4 enthalten je zwei unabhängige Öffnerkreise. Für W5 sind die tasterseitigen Anschlüsse von R4 und R5 gemeint, auf A03 liegen sie an Klemme J8. Die Serienwiderstände sitzen auf der Platine.
- Unten sechs geeignete Kabeleinführungen vorsehen. Für den Austritt an der kleinen Sensorbox wird eine siebte benötigt. Weitere Abdichtungen an Tasterstation und übrigen Feldgeräten hängen von deren Anschlussart ab. Die Verschraubungsgröße anhand des gemessenen **Außendurchmessers einschließlich Mantel** wählen. Nur einen runden Mantel je einfacher Dichtung klemmen. Stecker und Gegenmutter beim Platzbedarf mitrechnen.
- Beispiele mit Gegenmutter sind [KVR M12 LG-MGM 22941201](https://www.spelsberg.de/outdoorgehaeuse/zubehoer/22941201/) für 2 bis 6,5 mm und [KVR M16 LG-MGM 22941601](https://www.spelsberg.de/zubehoer-1/allgemeines-zubehoer/22941601/) für 4 bis 10 mm. Gewinde, Wandstärke, Dichtung und Anzugsmoment nach den jeweiligen Herstellerangaben prüfen. Das Schutzartzeichen eines Zubehörteils ist kein Prüfnachweis für die gesamte Kombination.
- W6 mit flexibler, für wiederholte Bewegung geeigneter Leitung kurz und abseits von W2 führen. Kabel beidseitig gegen Zug entlasten, die freie Schleife aber beweglich lassen. Bei laufendem Motor die Signalqualität von SDA und SCL und mögliche Aussetzer prüfen. Für größere Distanzen die Kommunikation neu auslegen.
- Leitungen mit Tropfschleife führen. Sonnenerwärmung reduzieren. Bei starken Temperaturwechseln kann ein passendes [Druckausgleichselement, z. B. FIBOX GVPPA M12L](https://www.fibox.com/de/produkte/gehaeuse/ventilation-devices/ventilation-devices/7016700), sinnvoll sein. Montageort und Eignung für das Fremdgehäuse prüfen. Die Membran verringert Druckunterschiede. Kondensat bleibt möglich. Keine ungedichteten Ablaufbohrungen setzen.
- Nach dem Einbau Dichtungen, Verschlüsse, Kabeleinführungen, Zugentlastung und Außenzubehör prüfen. Die Schutzarten des Leergehäuses gelten nicht automatisch für den Umbau. IP66 beschreibt Schutz gegen starkes Strahlwasser, IP67 gegen zeitweiliges Eintauchen unter Prüfbedingungen. Dauerhaftes Untertauchen ist nicht vorgesehen.

## Welchen Prüfstand bildet das Modell ab?

Das FreeCAD-Modell ist eine Platzstudie aus vereinfachten Körpern. Die rechnerische Volumenkontrolle am Stand A02 ergab keine Überschneidungen. Die Gehäusewand ist aus Außen- und Innenmaßen vereinfacht, Deckelteilung und Stützen sind Annahmen. Die Einführungen markieren den äußeren Platzbedarf. Bohrungen, Gegenmuttern, Kabelbögen, Rippen, Schraubdome und alle Stecker sind am realen Gehäuse zu prüfen. Die Sensorbox ist separat dargestellt und noch nicht am Panel befestigt.

Die KiCad-Regelprüfung gilt für das Ergänzungsblatt. Es wurden neun verbundene Netze kontrolliert. Der Funktionstest der Hardware, die endgültige Dichtheit und eine Freigabe für unbeaufsichtigten Betrieb stehen aus.

Vor jedem Motorversuch die Last sichern und beide Rastbolzen entfernen. S3 und S4 zuerst ohne eingekoppelten Motor testen. D9 und D10 melden bei geöffnetem Kontakt HIGH. Ein Leitungsbruch im Rückmeldepfad führt ebenfalls zu HIGH. Der Antrieb muss bei Fehlern abschalten und gesperrt bleiben. Bei 0/0 läuft der Treiber frei. Die Mechanik muss den Träger halten. Mechanische Anschläge, Nachlauf, Quetschschutz und Windlast separat nachweisen.

Der Automatikbetrieb ist ein Funktionsentwurf. Die Steuerung benötigt eine gültige Zeitquelle, eine eindeutige Betriebsartenwahl und manuelle Fehlerquittierung. Die Kamera-SIM bietet dem ESP32 keine direkte Internetverbindung. Bei fester Ost-West-Achse den Sonnenstand auf die Bewegungsebene projizieren. Bei ungültiger Zeit bleibt die Automatik gesperrt. Die Schwellen 3° zum Start und 1° zum Anhalten sind Versuchsparameter.

## Weitere technische Quellen

- [Spelsberg, Montage und Kondenswasser](https://www.spelsberg.de/service/technische-informationen/technische-informationen/montage-und-installationshinweise/) und [GEOS-Produkthandbuch](https://www.spelsberg.de/media/redaktion/Service/Downloads/prospekte/DE/GEOS_Produkthandbuch_deutsch.pdf)
- [BOPLA, IP66](https://www.bopla.de/technische-daten/technische-informationen/schutzarten/ip-66) und [IP67](https://www.bopla.de/technische-daten/technische-informationen/schutzarten/ip-67)
- [MEAN WELL, DDR-15](https://www.meanwell.com/Upload/PDF/DDR-15/DDR-15-spec.pdf) und [Installation DDR](https://www.meanwell.com/Upload/PDF/DDR%20DIN%20rail%20power%20supply.pdf)
- [Seeed XIAO ESP32-S3](https://wiki.seeedstudio.com/xiao_esp32s3_getting_started/) und [Analog Devices ADXL345](https://www.analog.com/media/en/technical-documentation/data-sheets/adxl345.pdf)
- [Pololu DRV8876](https://www.pololu.com/product/4036) und [Glideforce GF01](https://www.pololu.com/product/4463)
