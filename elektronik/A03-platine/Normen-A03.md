# Normen zur Platine A03

Stand 22. Dezember 2026. Die Übersicht zeigt, welche Norm in den Unterlagen A03 und im Versorgungsplan A02 wo umgesetzt ist. Die Normtexte lagen dabei nicht vor. Es ist eine Eigenprüfung, keine Konformitätserklärung.

## Angewendete Normen

| Norm | Ausgabe | Umsetzung | Stand |
|---|---|---|---|
| [DIN EN 61082-1](https://www.dinmedia.de/de/norm/din-en-61082-1/235350315), Dokumente der Elektrotechnik | 2015-10, Berichtigung 1 2016-10 | [Stromlaufplan A03](Doku/Stromlaufplan-A03-A3.pdf) und [Versorgungsplan A02](../A02-gehaeuse/KiCad/Versorgung-A02.pdf), je ein Blatt A3 | weitgehend |
| [IEC 60617](https://webstore.iec.ch/en/publication/2723), Schaltzeichen | Datenbank 2026 | Eigene Symbole in `KiCad/Solar.kicad_sym`. Module und Klemmen sind als Rechteck gezeichnet. | weitgehend |
| DIN EN IEC 81346, Referenzkennzeichnung | [Teil 1](https://www.dinmedia.de/de/norm/din-en-iec-81346-1/371543012) 2024-07, [Teil 2](https://www.dinmedia.de/de/norm/din-en-iec-81346-2/320735342) 2020-10 | R, C, F, Q, S und M passen. J, U, TP und H folgen dem US-Gebrauch, das Vorzeichen „−“ fehlt. | teilweise |
| [DIN EN 61666](https://www.dinmedia.de/de/norm/din-en-61666/361067211), Anschlüsse | 2023-04 | Klemme und Pin eindeutig benannt, aber als J4.1 statt −X4:1 | teilweise |
| [DIN EN ISO 7200](https://www.dinmedia.de/de/norm/din-en-iso-7200/69093619), Schriftfelder | 2004-05 | [Maßzeichnung](Doku/Leiterplatte-A03-Masse-A4.pdf) mit Eigentümer, Nummer, Titel, Datum, Ersteller, Dokumentenart und Blatt. „Genehmigt von“ ist offen. Die Stromlaufpläne haben das KiCad-Schriftfeld ohne diese Angaben. | teilweise |
| [DIN EN ISO 5457](https://www.dinmedia.de/en/standard/din-en-iso-5457/278410251), Zeichnungsvordrucke | 2017-10 | Maßzeichnung in A4 quer, Rand links 20 mm, sonst 10 mm, mit Suchraster und Mittenmarken. Die Stromlaufpläne haben das Suchraster, links aber nur 10 mm Rand. | teilweise |
| [DIN EN ISO 129-1](https://www.dinmedia.de/de/norm/din-en-iso-129-1/333197796), Bemaßung | 2022-02 | Maßzeichnung 1:1 mit Außenmaßen, Lochabständen und Koordinatentabelle | umgesetzt |
| [IPC-2221C](https://shop.ipc.org/ipc-2221/ipc-2221-standard-only/Revision-c/english) und [IPC-2222B](https://www.en-standard.eu/ipc-2222-revision-b/), Leiterplattenentwurf | 2023 und 2020 | Abstände, Bohrungen und Restringe sind gegen die Grenzen des Fertigers geprüft, nicht gegen die IPC-Tabellen. | teilweise |

Kennbuchstaben wie R und C regelt die IEC 81346 (Borgeest 2021, S. 6).

## Nicht anwendbar

| Norm | Grund |
|---|---|
| [ISO 11898-1](https://www.iso.org/standard/86384.html) und [ISO 11898-2](https://www.iso.org/standard/85120.html), CAN | A03 hat keinen CAN-Bus. Sensor und INA226 hängen am I²C-Bus. |
| [DIN 72552-2](https://www.dinmedia.de/de/norm/din-72552-2/205509508), Klemmen in Kraftfahrzeugen | Die Anlage gehört zu keinem Kfz-Bordnetz. |

## Regeln für den Fertiger

Die Designregeln sollen zu den Möglichkeiten der Fertigung passen (The KiCad Team o. J., S. 26). `KiCad/Solar-A03.kicad_dru` ergänzt deshalb die Projektregeln um Grenzen von [JLCPCB](https://jlcpcb.com/capabilities/pcb-capabilities). KiCad wendet die Datei bei jedem DRC an.

| Regel | Grenze |
|---|---:|
| Texthöhe im Bestückungsdruck | ≥ 1,0 mm |
| Strichstärke von Text und Linien im Bestückungsdruck | ≥ 0,15 mm |
| Bestückungsdruck zum Pad | ≥ 0,15 mm |
| Restring der Bauteilbohrungen | ≥ 0,18 mm |
| Bauteilbohrung zu fremdem Kupfer | ≥ 0,28 mm |
| Bauteilbohrung zu Bauteilbohrung | ≥ 0,45 mm |

Die Berichte liegen unter [Pruefung](Pruefung).

## Offen

- Stromlaufpläne auf ein Zeichnungsblatt nach ISO 5457 und ISO 7200 umstellen.
- Entscheiden, ob die Kennbuchstaben auf IEC 81346 umgestellt werden. Das betrifft Schaltplan, Bestückungsdruck, Stückliste und alle Notizen.
- Maßzeichnung prüfen und freigeben.

## Literatur

- Borgeest, K. (2021): *Elektronik in der Fahrzeugtechnik. Hardware, Software, Systeme und Projektmanagement.* 4. Aufl. Wiesbaden: Springer Vieweg. DOI 10.1007/978-3-658-23664-9.
- The KiCad Team (o. J.): *Erste Schritte in KiCad.* Benutzerhandbuch zu KiCad 10.0.8, Revision der Dokumentation 8acc7624.
