# FixIT – Projektkonzept

## 1. Kurzbeschreibung

FixIT ist eine native iPhone-App zur Unterstützung bei der Diagnose typischer IT-Probleme. Benutzer geben eine Fehlermeldung oder Stichwörter ein. Die App sucht passende Einträge in einer lokal gespeicherten Wissensdatenbank und zeigt Problem, mögliche Ursache, Diagnosehinweise und Lösungsschritte an.

Die Kernfunktionen arbeiten offline. Eine KI-gestützte Analyse unbekannter Fehler ist optional und gehört nicht zum notwendigen Schul-Prototyp.

## 2. Zielgruppe

- IT-Auszubildende
- Fachinformatiker
- IT-Support und Systemadministration
- technisch interessierte Benutzer

## 3. Ziele des Prototyps

Der Prototyp soll auf einem iPhone vorführbar und ohne Internetverbindung nutzbar sein. Ein Benutzer muss:
1. eine Fehlermeldung eingeben oder nach Stichwörtern suchen können,
2. passende bekannte Fehler finden,
3. eine Detailansicht mit Ursache und Lösung öffnen,
4. eine Analyse lokal im Verlauf speichern können.

## 4. Muss-Funktionen

- Modernes, gut lesbares Dark-Mode-Design
- Dashboard mit Schnellzugriff
- Suche in einer lokalen Fehlerdatenbank
- Trefferliste mit Titel und Kategorie
- Detailansicht: Problem, Ursache, Diagnose und Lösung
- Mindestens fünf bis acht vorbereitete Beispieldatensätze
- Lokaler Analyseverlauf
- Verständliche Rückmeldung bei leerer Eingabe oder keinem Treffer

## 5. Kann-Funktionen

Nur umsetzen, wenn die Muss-Funktionen stabil funktionieren:
- Favoriten
- Filter nach Plattform und Kategorie
- Erweiterte Stichwortgewichtung
- Optionale externe KI-Analyse
- Import von Logdateien oder Screenshots
- Export von Analysen

## 6. Beispiel-Datensätze

Für den ersten Prototyp sind unter anderem folgende Fehler vorgesehen:
- Docker: Bind/Port already allocated
- Linux: Permission denied
- Linux: No space left on device
- Windows/Netzwerk: DNS server not responding
- Netzwerk: Connection timed out
- Linux: Service failed to start
- Windows: Access denied
- Proxmox: Storage unavailable

Die Einträge sind Beispiele und müssen als nachvollziehbare, sichere Diagnosehinweise formuliert werden.

## 7. Suchverhalten

Die Suche soll Groß-/Kleinschreibung und einfache Unterschiede bei Leerzeichen ignorieren. Sie soll Titel, Fehlermeldung und hinterlegte Stichwörter berücksichtigen. Eine einfache gewichtete Stichwortsuche reicht für den Prototyp. Keine externe Suchmaschine und keine semantische Suchinfrastruktur erforderlich.

## 8. Datenmodell – Vorschlag

### TroubleshootingEntry
- id: eindeutige ID
- title: Titel des Problems
- category: Kategorie
- platform: Plattform oder Produkt
- errorMessage: typische Fehlermeldung
- keywords: Suchbegriffe
- cause: mögliche Ursache
- diagnosis: Diagnosehinweise
- solution: Lösungsschritte
- commands: optionale Beispielbefehle
- isFavorite: Favoritenstatus

### AnalysisHistory
- id: eindeutige ID
- inputText: ursprüngliche Sucheingabe
- matchedEntryID: optionaler Verweis auf den gefundenen Eintrag
- createdAt: Zeitstempel

Das konkrete SwiftData-Modell darf an die tatsächlich gewählte Implementierung angepasst werden.

## 9. Technische Leitplanken

- Swift und SwiftUI
- SwiftData für lokale persistente Daten
- Keine Anmeldung und kein Backend für den Prototyp
- Beispieldaten lokal bereitstellen und beim ersten Start initialisieren
- Optionale KI nur über eine klar getrennte Service-Abstraktion
- Keine API-Schlüssel in die App oder ins Repository einchecken
- Keine automatische Ausführung von Shell-Befehlen oder Änderungen auf Zielsystemen
- Lösungsvorschläge als Hinweise darstellen; Benutzer müssen sie vor Ausführung prüfen

## 10. Designrichtung

- Modern Dark Mode
- Technisch, minimalistisch und professionell
- Dunkler Hintergrund, dezente Karten, blaue Akzentfarbe
- Grün für erfolgreiche Treffer, Orange für Warnungen
- Fehlermeldungen und Befehle in Monospace-Schrift
- Gute Lesbarkeit und native iOS-Bedienmuster

## 11. Schulischer Rahmen

Die Aufgabenstellung sieht drei Wochen Projektzeit und insgesamt zehn Stunden vor. Die auf dem Aufgabenblatt einzeln genannten Zeitblöcke ergeben jedoch nur sechs Stunden: 30 Minuten Ideenfindung, 30 Minuten Konzept, drei Stunden Entwicklung, eine Stunde Testen und eine Stunde Präsentation. Die übrigen vier Stunden sind im Aufgabenblatt nicht weiter aufgeschlüsselt.

Daher gilt:
- Die ausdrücklich genannten Zeitblöcke haben Vorrang.
- Die zehn Stunden werden als Gesamtbudget betrachtet.
- Zusätzliche Zeit wird nur nach Bedarf für Entwicklung, Test und Präsentationsvorbereitung verwendet.
- Ziel ist ausdrücklich ein funktionierender Prototyp, keine vollständige Produktreife.

## 12. Abnahmekriterien für die Demo

- App startet auf dem iPhone oder Simulator.
- Dashboard und Navigation funktionieren.
- Suche findet mehrere vorbereitete Fehler.
- Ein Treffer lässt sich mit Problem, Ursache und Lösung öffnen.
- Kein Treffer und leere Eingabe werden verständlich behandelt.
- Verlauf bleibt nach dem Schließen und erneuten Öffnen erhalten.
- Kernfunktionen benötigen keine Internetverbindung.

## 13. Mögliche spätere Erweiterungen

- Optionale KI-Analyse unbekannter Fehlermeldungen
- Logdatei-Import und Filterung
- Screenshot-/OCR-Analyse
- Eigene Wissenseinträge
- Export und Synchronisation
