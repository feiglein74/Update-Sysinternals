# Changelog

Alle wichtigen Änderungen an diesem Projekt werden in dieser Datei dokumentiert.

Das Format basiert auf [Keep a Changelog](https://keepachangelog.com/de/1.0.0/),
und dieses Projekt folgt [Semantic Versioning](https://semver.org/lang/de/).

## [Unveröffentlicht]

### Geplant

- Alle Code-Kommentare auf Deutsch übersetzen
- Versionsnummer als Variable im Skript
- Git-Repository initialisieren
- Logging-Funktionalität

## [2.1] - 2016-02-15

### Hinzugefügt

- Detaillierte Fortschrittsinformationen während der Ausführung
- `Passthru`-Parameter hinzugefügt

### Geändert

- Standardverhalten: Dateien werden nicht mehr automatisch angezeigt während des Kopiervorgangs
- Anzeige nur bei Verwendung des `-Passthru` Parameters

## [2.0] - 2016-02-15

### Hinzugefügt

- Pfadvalidierung in einen Sequence-Schritt verschoben
- Automatische Erstellung des Zielordners, falls dieser nicht existiert
- Fehlerbehandlung für das Starten des WebClient-Dienstes
- Unterstützung und Tests für Remote-Verarbeitung
- Code zum Herunterladen einer Liste von Online-Dateien vor dem Vergleich
- Remote-Installation getestet und verifiziert

### Geändert

- Aktivitäten für Kompatibilität mit PowerShell 3.0 modifiziert
- Mehrere Sequences kombiniert, um Scoping-Probleme zu vermeiden
- Versionsanforderung auf v4 geändert (keine v3-Clients mehr zum Testen verfügbar)
- Download-Strategie optimiert: Vergleich mit Online-Liste statt einzelner Dateiabfragen

### Verbessert

- Performance durch paralleles Herunterladen (throttle 8)
- Effizienz durch Vorab-Download der Dateiliste

## [1.0] - Datum unbekannt

### Hinzugefügt

- Erste Version des Workflows
- Grundlegende Funktion zum Herunterladen von Sysinternals-Tools
- WebClient-Dienstverwaltung
- Parallele Downloads mit Drosselung

---

## Legende der Änderungstypen

- **Hinzugefügt** für neue Features
- **Geändert** für Änderungen an bestehender Funktionalität
- **Veraltet** für Features, die bald entfernt werden
- **Entfernt** für entfernte Features
- **Behoben** für Bugfixes
- **Sicherheit** bei Sicherheitslücken
