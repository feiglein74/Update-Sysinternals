# Changelog

Alle wichtigen Änderungen an diesem Projekt werden in dieser Datei dokumentiert.

Das Format basiert auf [Keep a Changelog](https://keepachangelog.com/de/1.0.0/),
und dieses Projekt folgt [Semantic Versioning](https://semver.org/lang/de/).

## [Unveröffentlicht]

### Geplant

- Logging-Funktionalität mit Zeitstempel
- `-WhatIf` Parameter für Trockenlauf
- Prüfsummen-Validierung nach Download
- Konfigurationsdatei für Standard-Einstellungen

## [3.0] - 2025-11-14

### Hinzugefügt

- **PowerShell 7+ Kompatibilität**: Vollständige Unterstützung für moderne PowerShell-Versionen
- Neues Skript `Update-Sysinternals.ps1` als moderne Alternative
- `ThrottleLimit`-Parameter zur Steuerung paralleler Downloads (Standard: 8)
- HTTPS-Downloads statt WebDAV-Zugriff
- Umfassende deutsche Dokumentation (README, CHANGELOG, TODO, CLAUDE.md)
- Git-Repository mit Versionskontrolle
- `.gitignore` für sauberes Repository-Management
- Verweis auf Original-Skript von Jeff Hicks

### Geändert

- **BREAKING**: PowerShell Workflow durch normale Funktion ersetzt
- **BREAKING**: WebDAV (`\\live.sysinternals.com`) durch HTTPS (`https://live.sysinternals.com`) ersetzt
- `foreach -parallel` durch `ForEach-Object -Parallel` ersetzt (PowerShell 7 Feature)
- Keine WebClient-Dienst-Abhängigkeit mehr erforderlich
- HTML-Parsing für Dateiliste statt WebDAV-Verzeichniszugriff
- Alle Code-Kommentare auf Deutsch übersetzt
- Bessere Fehlerbehandlung mit Try-Catch-Blöcken
- Mindestanforderung: PowerShell 7.0 (statt 4.0)

### Entfernt

- Abhängigkeit vom WebClient-Dienst
- Workflow-spezifische Konstrukte (Sequence-Blöcke)
- `$workflow:` Scope-Variablen

### Verbessert

- Performance durch moderne `Invoke-WebRequest` mit `-UseBasicParsing`
- Zuverlässigkeit durch HTTPS statt WebDAV
- Wartbarkeit durch strukturierte Funktion mit begin/process/end
- Plattformkompatibilität (läuft überall wo PowerShell 7 verfügbar ist)

### Hinweis

Das Original-Skript `Update-SysinternalsWorkflow.ps1` (v2.1) bleibt für Kompatibilität mit PowerShell 5.1 erhalten.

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
