#!/usr/bin/env python3
"""V4 • Sonnenstand und Panelneigung, ohne Hardwarezugriff.

Python 3.9 oder neuer, nur Standardbibliothek. Zeit immer mit UTC-Offset.
NOAA-Näherung (Q16 im Bauleitfaden), geometrische Sonnenhöhe.
Das Modell berechnet direkte Einstrahlung ohne Schatten, Wetter oder Brechung.
"""
import argparse
import calendar
import math
from datetime import datetime, timezone

# Beispielstandort, vor Gebrauch durch den eigenen ersetzen
BREITE = 51.0
LAENGE = 10.0   # Grad Ost positiv
UNTEN, OBEN = 30.0, 70.0


def sonne(zeit, breite=BREITE, laenge=LAENGE):
    """Geometrische Höhe und Azimut ab Nord im Uhrzeigersinn, beides in Grad."""
    if zeit.utcoffset() is None:
        raise ValueError("UTC-Offset fehlt, z. B. +01:00 oder Z angeben.")
    if not -90 <= breite <= 90 or not -180 <= laenge <= 180:
        raise ValueError("Geografische Koordinaten außerhalb des Wertebereichs.")
    utc = zeit.astimezone(timezone.utc)
    tag = utc.timetuple().tm_yday
    stunde = utc.hour + utc.minute / 60 + (utc.second + utc.microsecond / 1e6) / 3600
    tage = 366 if calendar.isleap(utc.year) else 365
    gamma = 2 * math.pi / tage * (tag - 1 + (stunde - 12) / 24)
    c, s = math.cos, math.sin
    zeitgleichung = 229.18 * (
        0.000075 + 0.001868 * c(gamma) - 0.032077 * s(gamma)
        - 0.014615 * c(2 * gamma) - 0.040849 * s(2 * gamma)
    )
    dekl = (0.006918 - 0.399912 * c(gamma) + 0.070257 * s(gamma)
            - 0.006758 * c(2 * gamma) + 0.000907 * s(2 * gamma)
            - 0.002697 * c(3 * gamma) + 0.00148 * s(3 * gamma))
    h = math.radians((60 * stunde + zeitgleichung + 4 * laenge) / 4 - 180)
    phi = math.radians(breite)
    oben = s(phi) * s(dekl) + c(phi) * c(dekl) * c(h)
    sued = s(phi) * c(dekl) * c(h) - c(phi) * s(dekl)
    ost = -c(dekl) * s(h)
    return (math.degrees(math.asin(max(-1.0, min(1.0, oben)))),
            math.degrees(math.atan2(ost, -sued)) % 360)


def ziel(hoehe, azimut):
    """Geometrisches Ziel in Grad, None für Ruhe. Feste Ost-West-Achse."""
    if not (10 <= hoehe <= 90 and 0 <= azimut <= 360):
        return None
    h, a = map(math.radians, (hoehe, azimut))
    sued = math.cos(h) * math.cos(a - math.pi)
    beta = math.degrees(math.atan2(sued, math.sin(h)))
    return min(OBEN, max(UNTEN, beta))


def laenge(beta):
    """Gelenkabstand in mm, nur für die Beispielgeometrie der Tafel 07."""
    if not UNTEN <= beta <= OBEN:
        raise ValueError("Winkel außerhalb des gewählten Bereichs.")
    return math.sqrt(240**2 + 80**2 - 2*240*80*math.cos(math.radians(beta)))


def datum(s):
    if s.endswith("Z"):
        s = s[:-1] + "+00:00"
    zeit = datetime.fromisoformat(s)
    if zeit.utcoffset() is None:
        raise ValueError("Zeitzone fehlt. Beispiel 2026-12-21T11:18:00Z")
    return zeit


def selbsttest():
    assert abs(ziel(30, 180)-60) < 1e-10
    assert abs(ziel(30, 120) - 40.89339465) < 1e-6
    assert abs(ziel(30, 240) - ziel(30, 120)) < 1e-10
    assert ziel(9.999, 180) is None and ziel(-20, 120) is None
    assert ziel(10, 180) == 70 and ziel(62.2, 180) == 30
    assert ziel(float("nan"), 180) is None and ziel(45, float("nan")) is None
    assert 62.0 < sonne(datum("2026-06-21T11:21:00Z"))[0] < 62.5
    assert 15.0 < sonne(datum("2026-12-21T11:18:00Z"))[0] < 15.7
    assert ziel(*sonne(datum("2026-12-21T23:00:00Z"))) is None
    assert sonne(datum("2026-06-21T13:21:00+02:00")) == sonne(datum("2026-06-21T11:21:00Z"))
    assert [round(laenge(b),1) for b in (30,50,55,70)] == [175.3,198.3,204.9,225.5]
    assert abs(laenge(70) - laenge(30) - 50.1944) < 0.001
    try:
        datum("2026-06-21T13:00")
    except ValueError:
        pass
    else:
        raise AssertionError("Zeitangabe ohne Zeitzone angenommen")
    print("Rechentests bestanden. Keine Motorsteuerung und kein Hardwaretest.")


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("zeit", nargs="?", help="ISO-Zeit mit Offset oder Z. Ohne Angabe gilt die Systemzeit.")
    parser.add_argument("--test", action="store_true", help="Berechnung prüfen")
    args = parser.parse_args()
    if args.test:
        selbsttest()
        return
    try:
        zeit = datum(args.zeit) if args.zeit else datetime.now(timezone.utc)
    except ValueError as fehler:
        parser.error(str(fehler))
    h, a = sonne(zeit)
    beta = ziel(h, a)
    print(f"{BREITE}° N, {LAENGE}° O | {zeit.astimezone(timezone.utc).isoformat()} | Höhe {h:.2f}° | Azimut {a:.2f}°")
    if beta is None:
        print("Ruhe. Kein Verstellauftrag.")
    else:
        print(f"Rechenwert β = {beta:.2f}° | Bolzenabstand L = {laenge(beta):.2f} mm")
    print("Reines Rechenmodell. Keine Ansteuerung von Hardware.")


if __name__ == "__main__":
    main()
