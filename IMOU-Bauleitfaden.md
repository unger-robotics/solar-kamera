---
title: "Bauleitfaden zur Solarhalterung"
subtitle: "Stufen V1 bis V4 für die IMOU AOV PT"
date: 2026-12-22
tags: [solarkamera, bauleitfaden, mechatronik]
---

# Bauleitfaden zur Solarhalterung

Der Leitfaden begleitet die zehn Tafeln in [IMOU-Solarprojekt.pdf](bauleitfaden/IMOU-Solarprojekt.pdf), einzeln als SVG unter [tafeln](bauleitfaden/tafeln). Er beschreibt einen **Tischversuch**, keine geprüfte Wand- oder Dachbefestigung.

| Stufe | Thema | Tafeln |
|-------|------------------------------------|--------|
| | Überblick und Winkel | 01, 02 |
| V1 | Rastung von Hand | 03, 04 |
| V2 | Winkel und Leistung messen | 05, 06 |
| V3 | Linearantrieb | 07, 08 |
| V4 | Sollwinkel aus dem Sonnenstand | 09 |
| | Stückliste und Nutzen | 10 |

## Vor dem Bau

1. **Akkustand beobachten.** Die Originalhalterung mehrere Tage nutzen und den Akkustand notieren, im Dezember möglichst bei 70°. Bleibt der Akku ausreichend geladen, ist die Verstellung vor allem ein Mechatronikprojekt.
2. **Typenschilder fotografieren.** Kamera und Panel, dazu Stecker und Kabelabgang.
3. **Panel vermessen.** Außenmaße, nutzbare Haltepunkte, Bohrabstände, Masse einschließlich Träger und Schwerpunkt.
4. **Winkel festlegen.** Einstellplan, Ausrichtung und Rechnung stehen in [halterung.md](halterung.md).

Ob sich eine Nachführung lohnt, entscheidet der zusätzliche Ertrag nach Abzug des Eigenverbrauchs. Die Rechnung dazu steht [am Ende](#lohnt-sich-die-nachführung).

## V1: Rastung

Für den unbelasteten Prototyp genügen Multiplexreste: 12 mm für Wangen und Schwenkarme, 15 mm für die Grundplatte und 9 mm für den Panelträger. Für die manuelle Rastung reichen gerade Schnitte, ein Außenbogen und Bohrungen. Das Sichtfenster in der Wange kann entfallen.

1. **Schablonen drucken.** [Multiplex-Schablonen-A03.pdf](halterung/Multiplex-Schablonen-A03.pdf) mit 100 % und ohne Seitenanpassung ausgeben. Zuerst die 100-mm-Kontrollstrecke mit dem Stahllineal prüfen.
2. **Teile zuschneiden.** Maße und Stückzahlen stehen unter [Gültige Maße](halterung.md#gültige-maße). Den Träger vorher mit dem Originalhalter abgleichen.
3. **Wangen bohren.** Beide Wangen deckungsgleich spannen. Achse O liegt 25 mm von links und 42 mm von unten, Bohrung Ø 8,5 mm. Die vier Rastlöcher mit Ø 6,5 mm für M6 bohren und entgraten. Von O aus zeigt x nach Norden und y nach oben:

   | Winkel | Radius | x | y |
   |-------:|-------:|---------:|---------:|
   | 30° | 100 mm | 86,60 mm | 50,00 mm |
   | 50° | 100 mm | 64,28 mm | 76,60 mm |
   | 55° | 70 mm | 40,15 mm | 57,34 mm |
   | 70° | 100 mm | 34,20 mm | 93,97 mm |

4. **Schwenkarme bohren.** Löcher auf der Mittellinie bei 25 mm (Achse), 95 mm und 125 mm ab der linken Kante. Das innere Rastloch gilt für 55°, das äußere für 30°, 50° und 70°.
5. **Zusammenbauen.** Wangen außen, Arme innen. Die Lager mit Distanzstücken freigängig halten. Den Träger über die Haltepunkte parallel zu den Armen montieren und die Solarfläche unverändert lassen. Beide Seiten mit M6, Scheiben und gesicherten Muttern verriegeln. Das Kabel mit Zugentlastung und Bewegungsreserve führen.
6. **Prüfen.** Vor jedem Lösen den Träger abstützen. Alle vier Positionen mehrfach einstellen, beide Seiten sichern und den Winkel nachmessen. Träger, Achse, Schraubenköpfe und Kabel dürfen nirgends anstoßen.

**Warum zwei Lochkreise?** Auf dem 100-mm-Kreis lägen 50° und 55° nur 8,72 mm auseinander. Zwischen zwei Löchern Ø 6,5 mm blieben 2,22 mm Material.

> [!note] Stand der Tafeln 03 und 04
>
> Die Tafeln sind älter als die Schablonen A03. Ihre Lochkoordinaten ab O gelten weiter. Wangenkontur und Achshöhe kommen aus den A03-Schablonen.

Hinweise zu Säge, Führung und Fräse stehen in [werkzeug.md](werkzeug.md).

## V2: Winkel und Leistung messen

### Was der INA226 misst

Der Sensor erfasst Strom und Spannung an der gewählten Anschlussstelle. Am Kameraeingang wären darin der Kamerabetrieb und eine mögliche Akkuladung samt Verlusten enthalten. Der Strom im internen Akku bleibt unbekannt. Die Akkuanzeige der App ergänzt die Messung als Trend.

### Prüfkreis ohne Kamera

Zuerst den unabhängigen Prüfkreis aufbauen. Die Kamera bleibt getrennt.

1. Am ausgeschalteten Labornetzteil Plus über **einen** 20-mΩ-Messwiderstand (Shunt) an die 10-Ω-Prüflast führen, die andere Seite der Last an Minus.
2. IN+ an die Quellenseite und IN− an die Lastseite des Shunts legen. Beide Messleitungen direkt an den Anschlüssen des Shunts abgreifen.
3. VBUS an die Lastseite, GND an Minus.
4. Bei einem fertigen Modul den vorhandenen Shunt ablesen: R100 hat 100 mΩ, R020 hat 20 mΩ. Keinen zweiten Shunt ungeprüft parallel anschließen.

| XIAO ESP32-S3 | ADXL345 | INA226 |
|------------------|----------------------------|----------------------|
| 3V3 und GND | Versorgung für 3,3 V und GND | VS und GND |
| D4 / GPIO5 | SDA | SDA |
| D5 / GPIO6 | SCL | SCL |
| I²C-Adresse | 0x53 (ALT ADDRESS an GND, CS an 3,3 V) | 0x40 (A0 und A1 an GND) |

Die Pull-up-Widerstände dürfen SDA und SCL nur auf 3,3 V ziehen. Bei mehreren Modulen liegen ihre Pull-ups parallel, das vorher prüfen. Sensorleitungen kurz halten. (Q10–Q13)

### Winkel

- ADXL345 starr montieren, +X zeigt bergauf, +Z von der Fläche weg. Sensor in den Messbetrieb schalten.
- Bei ruhendem Träger 20 Werte mitteln und den Winkel berechnen:

$$
\beta = \operatorname{atan2}(a_X, a_Z) \cdot \frac{180^\circ}{\pi}
$$

- Die Anzeige in waagerechter Lage als Nullfehler abziehen. Jede Stellung mit dem Neigungsmesser vergleichen.
- Versuchsziel: höchstens ±2° Abweichung, bei 50° dreimal wiederholt.

### Strom, Spannung und Energie

Netzteil auf 5,00 V und 0,60 A Strombegrenzung einstellen. Die Last auf eine hitzebeständige Unterlage setzen, **sie wird heiß**. Spannungen mit dem Fluke 175 gegenprüfen.

| Größe | Rechnung | Erwartung |
|----------------------|----------------------|----------:|
| Strom | 5,00 V / 10,02 Ω | 0,499 A |
| Spannung am Shunt | 0,499 A · 0,020 Ω | 9,98 mV |
| Spannung an der Last | 0,499 A · 10 Ω | 4,99 V |
| Leistung an der Last | 4,99 V · 0,499 A | 2,49 W |

- **Register 0x01** enthält die Shuntspannung, vorzeichenbehaftet mit 2,5 µV pro Schritt. Durch den tatsächlichen Shuntwert teilen ergibt den Strom.
- **Register 0x02** enthält die Busspannung mit 1,25 mV pro Schritt.
- Die internen Strom- und Leistungsregister brauchen eine passende Kalibrierung.
- **Energie:** etwa jede Sekunde Spannung und Strom gemeinsam erfassen und je gültigem Intervall aufsummieren:

$$
\Delta E = \frac{U \cdot I \cdot \Delta t}{3600}
$$

Mit $U$ in V, $I$ in A und $\Delta t$ in s ergibt sich $\Delta E$ in Wh. Beispiel: 2,49 W über 0,5 h sind 1,245 Wh. Messlücken ausweisen. Kurze Motorimpulse brauchen eine schnellere, integrierende Erfassung.

> [!danger] Vor einer Messung an der Kamera
>
> Die Quellen nennen für das Panel 6 V oder 5 V, für den Kameraeingang 5 V / 2 A (Q3). Zuerst das eigene Set bestimmen und keine Fremdspannung an der Kamera ausprobieren.
>
> Nur einen passenden, vollständig durchverbundenen Messadapter verwenden, der Steckerfunktion und Abdichtung erhält. Bleibt die Eignung offen, das Originalkabel nicht verändern und am Prüfkreis weiterarbeiten.

Platine A03 ist nur für den Prüfkreis vorgesehen. Den Ladestrom der Kamera misst sie nicht.

## V3: Linearantrieb

### Geometrie

Die Werte sind ein Rechenbeispiel. Bei anderen Gelenkpositionen die Längen neu berechnen.

- O und A sind fest und liegen auf gleicher Höhe, A 240 mm nördlich von O.
- B bewegt sich mit dem Träger und sitzt mittig zwischen den Armen, 80 mm von O entfernt. Eine eigene Lasche verhindert Konflikte mit den Rastlöchern.
- OB verläuft parallel zur Panelfläche. Sitzt die Lasche versetzt, ändert sich die Rechnung.

Der Abstand der Gelenkmitten A und B folgt aus dem Kosinussatz:

$$
L(\beta) = \sqrt{240^2 + 80^2 - 2 \cdot 240 \cdot 80 \cdot \cos\beta} \ \text{mm}
$$

| Neigung | Abstand AB | Weg ab 30° |
|--------:|-----------:|-----------:|
| 30° | 175,34 mm | 0 mm |
| 50° | 198,29 mm | 22,9 mm |
| 55° | 204,88 mm | 29,5 mm |
| 70° | 225,54 mm | 50,2 mm |

### Beispielantrieb und Kraft

Der Glideforce GF01-120510-1-66 (Pololu 4463) hat 157 bis 257 mm Gelenkabstand, 100 mm Hub, 12 V, 22 N dynamische Nennlast, 40 N statische Grenzlast und höchstens 20 % Einschaltdauer. Seine Endschalter liegen an den Hubenden und damit außerhalb des genutzten Bereichs. Einen Positionsausgang hat er nicht. (Q14)

Angenommen sind 0,60 kg bewegte Masse mit dem Schwerpunkt 100 mm von O. Bei 30° gilt:

- Gewichtsmoment: 0,60 kg · 9,81 m/s² · 0,10 m · cos 30° ≈ 0,51 N·m
- Wirksamer Hebel: 240 mm · 80 mm · sin 30° / 175,34 mm ≈ 54,75 mm
- Kraft am Antrieb: rund 9,3 N, nur für das Gewicht

Wind, Schnee, Reibung, Stoß und Befestigung fehlen in dieser Rechnung. Das Panel allein wiegt laut IMOU 322 g (Q3, Panel FSP14-V2), dazu kommen Träger, Arme und Sensorbox. Deshalb **vor der Bestellung** die bewegten Teile wiegen, den Schwerpunkt bestimmen und eine Pappschablone über den ganzen Winkelbereich führen.

### Montage

1. Träger abstützen und **beide Rastschrauben entfernen**.
2. Antrieb an beiden Enden gelenkig und fluchtend lagern.
3. Vor dem Ankuppeln Bewegungsraum, Motoranschluss und Laufrichtung einzeln prüfen.
4. Quetschstellen abdecken, Grundplatte fixieren, Hände aus dem Schwenkbereich halten.
5. Der 12-V-Zweig muss jederzeit von Hand trennbar sein. Vor Eingriffen die Last abstützen und die Energiezufuhr trennen. (Q18)

### Verdrahtung

Der XIAO wird über USB versorgt. Der 12-V-Motorzweig läuft getrennt über Sicherung und DC-Trennschalter an VIN des Pololu-Trägers #4036. Sicherung und Schalter nach Leitung und Anlaufstrom auslegen. XIAO und Treiber teilen sich die Masse. Der Motor hängt an OUT1 und OUT2, ein Stützkondensator sitzt nahe am Treiber. Zum Solarpanel und zur Kamera besteht keine Verbindung. (Q10, Q14–Q15)

| Funktion | Anschluss | Beschaltung |
|--------------|----------------------|------------------------------------|
| Betriebsart | PMODE | vor der Freigabe auf 3,3 V, wählt zwei Richtungseingänge |
| Steiler | D0 / GPIO1 → oberer Öffner → IN1 | auf der Treiberseite 10 kΩ nach GND |
| Flacher | D1 / GPIO2 → unterer Öffner → IN2 | auf der Treiberseite 10 kΩ nach GND |
| Freigabe | D3 / GPIO4 → SLEEP | 10 kΩ nach GND, beim Start LOW |
| Fehler | D8 / GPIO7 ← FAULT | 10 kΩ nach 3,3 V, LOW bedeutet Störung |
| Endlagen | D9 / GPIO8 und D10 / GPIO9 | je zweiter Öffner gegen GND und 10 kΩ nach 3,3 V, HIGH bedeutet geöffnet oder Leitung unterbrochen |
| Taster | D6 / GPIO43 und D7 / GPIO44 | je 22 kΩ nach 3,3 V, Taster über 2,2 kΩ nach GND |

- D6 und D7 sind zugleich TX und RX. Als Eingänge konfigurieren, UART dort abschalten und Ausgaben über USB-CDC leiten.
- Ein **Öffner** ist im Normalzustand geschlossen. Jede Endlage braucht zwei getrennte Kontakte, einen für die Richtungssperre und einen für die Rückmeldung. Sie müssen für kleine Logikströme geeignet sein.
- Platine A03 enthält diese Beschaltung bereits. Ihre Klemmen stehen in [elektronik.md](elektronik.md).

> [!warning] Keine Sicherheitssteuerung
>
> Die Schaltung ist eine Funktionsstudie ohne zertifizierte Sicherheitsabschaltung. Gegen Klemmen sind zusätzliche mechanische Schutzmaßnahmen nötig.

### Inbetriebnahme

1. **Startzustand.** Ohne eingekuppelten Antrieb messen: IN1, IN2 und SLEEP müssen LOW sein. Taster beim Booten sperren, bis beide losgelassen sind. Auch nach einem Reset darf nichts von selbst anlaufen.
2. **Richtung.** Beide Ausgänge LOW halten, Treiber aktivieren und die Aufwachzeit aus dem Datenblatt abwarten. Kurz 1/0 testen, der Antrieb soll ausfahren, mit 0/1 einfahren. Sonst die Motoradern spannungsfrei tauschen. Bei 0/0 sind die Ausgänge hochohmig, die Mechanik muss die Last allein halten.
3. **Handbetrieb.** Nur bei genau einem gedrückten Taster fahren. Bei Loslassen, zwei Tastern, fehlender Freigabe oder Fehler sofort 0/0 und SLEEP LOW ausgeben. Vor einer Umkehr den Stillstand abwarten. Laufzeit und Plausibilität unabhängig von den Tastern überwachen.
4. **Fehlerfälle.** Beide Öffner einzeln von Hand auslösen, die Richtung muss direkt am Treibereingang gesperrt sein. Kontaktbruch, getrennten Winkelsensor und Versorgungsausfall prüfen. Fehler speichern, Last sichern und Ursache beheben, erst dann von Hand quittieren. Keine automatische Rückfahrt.
5. **Endlagen.** Betrieb von 30° bis 70°, zusätzliche Öffner bei 27° und 73°. Bis dahin bleiben rechnerisch nur 2,76 mm und 4,19 mm Hub. Nachlauf, Messfehler und Schaltweg messen und bei Bedarf Bereich oder Geschwindigkeit verringern. Mechanische Anschläge vor der Kollision vorsehen und den Antrieb nie absichtlich blockieren.

## V4: Sollwinkel aus dem Sonnenstand

Die Achse liegt von Ost nach West, der Träger ändert nur die Neigung. Eine Drehung um die Hochachse wäre ein eigenes zweites System. Deshalb wird die Sonnenrichtung auf die senkrechte Nord-Süd-Ebene projiziert. (Q16–Q17)

1. **Zeit und Ort.** Position und Weltzeit UTC bereitstellen, die Uhr über WLAN synchronisieren. Ohne WLAN eine gepufferte Echtzeituhr mit 3,3-V-Schnittstelle nutzen. Die Zeit nach Start, Uhrfehler und Stromausfall prüfen. Die Kamera-SIM gibt dem ESP32 keinen Datenzugang.
2. **Sonnenstand.** Mit der NOAA-Näherung Sonnenhöhe $h$ und Azimut $A$ berechnen. Der Azimut zählt von Norden im Uhrzeigersinn, Süden ist 180°. Grad vor den Winkelfunktionen in Radiant umrechnen.
3. **Sollwinkel.** Ergebnis in Grad umrechnen und auf 30° bis 70° begrenzen:

$$
S = \cos(h) \cdot \cos(A - 180^\circ) \qquad U = \sin(h) \qquad \beta = \operatorname{atan2}(S, U)
$$

Für $h = 30^\circ$ und $A = 120^\circ$ ergeben sich 40,9°, bei gleicher Höhe genau im Süden 60°.

| Versuchsparameter | Wert |
|------------------------------|------------------------------|
| Neue Sonnenberechnung | alle 15 min |
| Ruhe | unter 10° Sonnenhöhe |
| Start einer Fahrt | ab 3° Differenz |
| Ende einer Fahrt | bei höchstens 1° Restdifferenz |

- Bei ungültiger Zeit jeden Fahrauftrag sperren.
- In kurzen, begrenzten Impulsen fahren und im Stillstand nachmessen. Die 1° sind eine Regelschwelle, die absolute Genauigkeit hängt vom Abgleich des Sensors ab.
- Während der Fahrt Freigabe, Rückmeldungen, Laufzeit, Sensor und Fehler laufend überwachen. Bleibt der Winkelfortschritt aus oder läuft er falsch, verriegeln und beide Richtungen samt Freigabe abschalten. Das darf nicht auf die nächste Sonnenberechnung warten.

### Rechenmodell am Mac oder PC

[Sonnenstand.py](bauleitfaden/Sonnenstand.py) braucht Python ab Version 3.9 und keine Zusatzpakete. Es rechnet nur und steuert keine Hardware. Voreingestellt ist ein Beispielstandort bei 51° N und 10° O. Den eigenen Standort in `BREITE` und `LAENGE` am Anfang der Datei eintragen.

```bash
cd bauleitfaden
python3 Sonnenstand.py --test
python3 Sonnenstand.py 2026-06-21T13:21:00+02:00
python3 Sonnenstand.py 2026-12-21T12:18:00+01:00
```

| Fall | Sonnenhöhe | Sollwinkel | Gelenkabstand |
|-----------------|-----------:|-----------:|--------------:|
| 21. Juni 2026 | 62,45° | 30° | 175,34 mm |
| 21. Dezember 2026 | 15,58° | 70° | 225,54 mm |

Um die Tagundnachtgleichen kann die Näherung von den idealisierten Stichtagen abweichen.

Vorlagen für die Messungen: [Messprotokoll.csv](bauleitfaden/Messprotokoll.csv) und [Tagesvergleich.csv](bauleitfaden/Tagesvergleich.csv). Teile je Stufe: [Stueckliste.csv](bauleitfaden/Stueckliste.csv).

## Lohnt sich die Nachführung?

**Netto pro Tag = Energie des nachgeführten Panels − Energie des Referenzpanels − zusätzlicher Eigenverbrauch**

- **Referenz:** 55° fest oder die aktuelle saisonale Rastung. Die Wahl dokumentieren.
- **Vergleich:** am besten zwei gleiche Panels mit gleicher Last und Verschattung, zeitgleich aufgezeichnet. An verschiedenen Tagen lässt sich der Winkelgewinn kaum vom Wetter trennen. Ein voller Kameraakku kann die Leistungsaufnahme begrenzen.
- **Eigenverbrauch:** Elektronik, Bereitschaft, Wandlungsverluste und Motor, nur einmal abgezogen. USB und 12 V getrennt bilanzieren oder vor einer gemeinsamen Versorgung messen. Hinter der H-Brücke fehlt ein Teil der Zusatzenergie.

Beispiel mit frei gewählten Werten: 0,40 Wh Mehrertrag − 0,60 Wh Aufwand = −0,20 Wh pro Tag. Für die Energieversorgung lohnt die nächste Stufe erst, wenn der Vorteil über mehrere vergleichbare Tage wiederholbar ist. Als Lernversuch können V3 und V4 trotzdem interessant sein.

## Quellen

Die Tafeln verwenden dieselben Kürzel Q1 bis Q20. Plattenmaße, Rastpunkte, Gelenkgeometrie, Pinbelegung, Regelgrenzen und Versuchsziele sind eigene Vorschläge. Sie wurden rechnerisch geprüft, nicht am realen Panel gemessen.

| Kürzel | Fundstelle | Verwendung |
|--------|------------------------------------|--------------------------|
| Q1 | [IMOU, AOV PT und FAQ](https://store.imou.com/de-de/products/aov-pt) · [AOV-Funktion](https://new.imoulife.com/uk/product/detail/aov-pt-5mp) | Modellwahl, eigene SIM, Netzwerkwechsel, Aufnahme |
| Q2 | [EU-Datenblatt 5 MP](https://static-website.imou.com/5e5b85af-9949-4b6a-aa61-7b5f0cd2a510.pdf) · [IMOU-Spezifikation](https://www.imou.com/de/product/specs/aov-pt-5mp) | Abweichende Schwenkwinkel |
| Q3 | [Kit-Datenblatt, Seite 3](https://cdn-reichelt.de/documents/datenblatt/E910/IMOU_AOV_PT4GKIT_DB-DE.pdf) · [Panel-Datenblatt, Seite 3](https://static-website.imou.com/a845e032-b941-4ae0-8a30-15bb9c643f2e.pdf) | Kameradaten, Panelspannung 6 V oder 5 V, Kabellänge |
| Q4 | [ALDI TALK Home & Go S](https://www.alditalk.de/home-and-go-s) | Tarifbeispiel, keine Zusage für die Kamera |
| Q5 | [Imou Life](https://apps.apple.com/de/app/imou-life/id1071165451) | App für iPhone |
| Q6 | [Imou Life HD](https://apps.apple.com/de/app/imou-life-hd/id1628746674) | App für iPad |
| Q7 | [NOAA Solar Calculator](https://gml.noaa.gov/grad/solcalc/) | Sonnenlauf am eigenen Standort nachrechnen |
| Q8 | [SAENA, Leitfaden Photovoltaik, Seite 28](https://www.saena.de/download/broschueren/BEE_Leitfaden_Photovoltaik.pdf) | Ausrichtung und Neigung |
| Q9 | [IMOU-Solarpanel, Anleitung bei Manuals+](https://manuals.plus/m/5e2844f150ffee50b2fd4c3068b49caf049072017c8b1630ac70838a7ed5bce3) | Montagebeispiel, Einstellbereich offen |
| Q10 | [Seeed Studio, XIAO ESP32-S3](https://wiki.seeedstudio.com/xiao_esp32s3_getting_started/) | Pinzuordnung |
| Q11 | [Analog Devices, AN-1057](https://www.analog.com/en/resources/app-notes/an-1057.html) | Neigung aus Beschleunigung |
| Q12 | [Adafruit, ADXL345](https://www.adafruit.com/product/1231) · [Verdrahtung](https://learn.adafruit.com/adxl345-digital-accelerometer/assembly-and-wiring) | Beispielmodul und I²C |
| Q13 | [Texas Instruments, INA226](https://www.ti.com/lit/ds/symlink/ina226.pdf) | Messgrenzen, Register, Skalierung |
| Q14 | [Pololu 4463, Glideforce GF01](https://www.pololu.com/product/4463) · [Daten](https://www.pololu.com/product/4463/specs) | Beispielantrieb, Gelenkabstand, Last |
| Q15 | [Pololu 4036, DRV8876](https://www.pololu.com/product/4036) · [TI-Datenblatt](https://www.ti.com/lit/ds/symlink/drv8876.pdf) | Steuereingänge, Fehlersignal, Betriebsarten |
| Q16 | [NOAA, Näherungsformeln](https://www.gml.noaa.gov/grad/solcalc/solareqns.PDF) · [Espressif, Systemzeit](https://docs.espressif.com/projects/esp-idf/en/stable/esp32s3/api-reference/system/system_time.html) | Sonnenstand und Zeitsynchronisation |
| Q17 | [Sandia PVPMC, Angle of Incidence](https://pvpmc.sandia.gov/modeling-guide/1-weather-design-inputs/plane-of-array-poa-irradiance/calculating-poa-irradiance/angle-of-incidence/) | Geometrie des direkten Lichteinfalls |
| Q18 | [DGUV, Instandhaltung](https://aug.dguv.de/arbeitssicherheit/instandhaltung-wartung-multivac/) · [Pololu, elektrische Störungen](https://www.pololu.com/docs/0J44/4.1) | Energiequellen trennen, Motorleitungen führen |
| Q19 | [Einhell, gerade sägen](https://www.einhell.de/a/gerade-saegen-so-gehts-mit-einer-stichsaege/) · [Bosch, rund sägen](https://www.bosch-diy.com/de/de/all-about-diy/rund-saegen) | Werkstattpraxis |
| Q20 | [Milescraft SawGuide](https://milescraft.com/product/sawguide-2/) · [Bosch, Parallelanschlag](https://www.bosch-diy.com/de/de/p/parallelanschlag-fuer-stichsaegen-2908551) | Zubehörbeispiele, Passung zur Säge ungeklärt |
