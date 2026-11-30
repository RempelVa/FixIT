# FixIT

**Your Personal IT Troubleshooter** — eine native iPhone-App zur Diagnose typischer IT-Fehler.

## Projektziel

FixIT hilft dabei, bekannte IT-Fehlermeldungen schnell einzuordnen. Die App durchsucht eine lokale Wissensdatenbank und zeigt mögliche Ursachen sowie nachvollziehbare Lösungsschritte an. Eine KI-gestützte Analyse ist als optionale spätere Erweiterung vorgesehen; die Kernfunktionen müssen offline funktionieren.

## Geplante Funktionen

- Dashboard mit Schnellzugriff und zuletzt angesehenen Analysen
- Suche nach Fehlermeldungen und Stichworten
- Lokale Wissensdatenbank mit Kategorien und Plattformen
- Detailansicht mit Problem, Ursache, Diagnose und Lösung
- Lokaler Verlauf und Favoriten

## Technologie

- Swift und SwiftUI
- SwiftData für lokale Speicherung
- Xcode
- URLSession nur für eine optionale spätere KI-Anbindung

## Projektstatus

Konzeptphase / Vorbereitung. Ziel ist ein funktionsfähiger Prototyp für das Schulprojekt. Der Prototyp soll ohne Netzwerkverbindung nutzbar sein.

## Geplante Plattform

iPhone. Die konkrete Mindest-iOS-Version wird beim Anlegen des Xcode-Projekts anhand der verfügbaren Xcode-Version festgelegt.

## Hinweis

FixIT gibt Diagnosehinweise. Es führt keine Shell-Befehle oder Änderungen auf fremden Systemen automatisch aus. Lösungsvorschläge müssen vor der Ausführung geprüft werden.
