# Veröffentlichte Fassung

Stand 22. Dezember 2026. Das Repository enthält nur eigene Unterlagen und frei lizenzierte Schriften. Was fehlt, steht hier mit Quelle.

## Nicht enthalten

### Unterlagen Dritter

Datenblätter und Anleitungen sind urheberrechtlich geschützt. Mit der SHA-256 lässt sich prüfen, ob eine neu geladene Datei der hier verwendeten entspricht.

| Datei | Quelle | SHA-256 |
|---|---|---|
| `kamera/IMOU_AOV_PT4GKIT_DB-DE.pdf` | [reichelt](https://cdn-reichelt.de/documents/datenblatt/E910/IMOU_AOV_PT4GKIT_DB-DE.pdf) | `fccb2c93252db9f1c142e9f1faaa83290662206acecea7b06c16c82655bbdb38` |
| `kamera/IMOU-AOV-PT-5MP-Datenblatt-EU-EN.pdf` | [IMOU](https://static-website.imou.com/5e5b85af-9949-4b6a-aa61-7b5f0cd2a510.pdf) | `9517994397f1cf682e00c8cc3ecba72a9373c8c67159f52b06a1a04ae8d5bfba` |
| `elektronik/Spelsberg-GEOS-L-3030-18-o-70043301.pdf` | [Spelsberg, Produktseite](https://www.spelsberg.de/industrieleergehaeuse/bis-40-x-50-cm-flexibel/70043301/) | `c849272ab2e41e6ab7b01d369b795f1b07c9078b6d7458358c2a57b6364ff339` |
| `werkzeug/1403-SawGuide-Manual-v3.pdf` | [Milescraft](https://milescraft.com/wp-content/uploads/2021/10/1403-SawGuide-Manual-v3.pdf) | `18f10327853413d1e7776b49b81af28a33e5a71eac4a789430cc2f5d96342280` |
| `werkzeug/DE_Fraeszirkel_Manual.pdf` | [MaKoen, Produktseite](https://makoen.com/https/makoencom/Universal-Fraeszirkel) | `aeff436c61020286a9ab72846a7c011011428efe41add6d694984a69111e8c8e` |

Die beiden IMOU-Datenblätter waren am 22. Dezember 2026 bitgleich mit dem Download. Bei den drei anderen ist das nicht geprüft.

### Ältere Fassungen

Der Tischversuch A01, das Gehäusemodell A02, die erste Bohrschablone und die Notizen vor der Überarbeitung sind durch neuere Stände ersetzt und liegen nicht bei.

## Angepasst

- **Standort:** Die Unterlagen nennen nur „Standort bei 51° N“. Mittagshöhen und Idealwinkel sind auf 51,0° gerechnet. `bauleitfaden/Sonnenstand.py` rechnet mit einem Beispielort bei 51° N und 10° O.
- **Platine A03:** Auf dem hinteren Bestückungsdruck steht nur noch „2026“ ohne Ort. Auf dem vorderen sind 50 Texte von 0,85 bis 0,94 mm auf 1,0 mm Höhe vergrößert, die Mindesthöhe von [JLCPCB](https://jlcpcb.com/capabilities/pcb-capabilities). Die Bauteilumrisse sind von 0,12 auf 0,15 mm verstärkt, die Ringe um TP1 und TP2 dafür von 0,95 auf 1,0 mm Radius vergrößert. Die Footprints in `Solar_A03.pretty` weichen darin von der KiCad-Bibliothek ab. Das Gerber-ZIP ist danach mit KiCad 10.0.6 neu exportiert. Kupfer, Lötstopp, Kontur und Bohrungen sind bis auf die Kopfzeilen mit Version, Datum und Änderungsstand unverändert.
