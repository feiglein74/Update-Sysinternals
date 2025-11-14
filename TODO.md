# TODO

## Geplante Verbesserungen

### Version 3.0 (Aktuelle Version - 2025-11-14)

- [x] Alle Kommentare im Code auf Deutsch übersetzen
- [x] Git-Repository initialisieren
- [x] Deutsche Git-Commit-Nachrichten standardisieren
- [x] PowerShell 7+ Kompatibilität
- [x] Workflow durch normale Funktion ersetzen
- [x] WebDAV durch HTTPS-Downloads ersetzen
- [x] Neues Skript Update-Sysinternals.ps1 erstellen
- [ ] Tests auf Windows-System durchführen
- [ ] GitHub-Repository veröffentlichen

### Version 3.1 (Nächste Version)

- [ ] Versionsnummer in Skript-Variable auslagern
- [ ] Tests auf PowerShell 7.0, 7.2, 7.4 durchführen

### Zukünftige Features

#### Priorität: Hoch

- [ ] Logging-Funktionalität hinzufügen (Log-Datei mit Datum/Zeit der Updates)
- [ ] Trockenlauf-Modus implementieren (`-WhatIf` Parameter)
- [ ] Prüfsummen-Validierung nach dem Download
- [ ] Fortschrittsanzeige mit Prozentangaben verbessern

#### Priorität: Mittel

- [ ] Konfigurationsdatei für Standard-Destination und andere Einstellungen
- [ ] Unterstützung für mehrere Zielordner
- [ ] Ausschlussliste für bestimmte Tools implementieren
- [ ] E-Mail-Benachrichtigung bei erfolgreicher Aktualisierung oder Fehler
- [ ] Automatische Planung über Task Scheduler (Companion-Skript)

#### Priorität: Niedrig

- [ ] GUI-Version für Endbenutzer
- [ ] Backup alter Versionen vor Update
- [ ] Statistiken über heruntergeladene/aktualisierte Dateien
- [ ] Integration mit Package-Manager (Chocolatey, Scoop)

### Dokumentation

- [ ] Beispiel-Screenshots für README hinzufügen
- [ ] FAQ-Sektion mit häufigen Problemen und Lösungen
- [ ] Video-Tutorial erstellen
- [ ] PowerShell-Hilfe (Get-Help kompatibel) erweitern

### Tests

- [ ] Unit-Tests für einzelne Funktionen schreiben
- [ ] Integrationstests für den gesamten Workflow
- [ ] Test mit PowerShell 5.1 und PowerShell 7+
- [ ] Test auf verschiedenen Windows-Versionen

### Wartung

- [ ] Regelmäßige Überprüfung auf Kompatibilität mit neuen PowerShell-Versionen
- [ ] Überprüfung der Sysinternals-Freigabe auf Änderungen
- [ ] Code-Refactoring für bessere Wartbarkeit

## Erledigte Aufgaben

- [x] README.md erstellt (2025-11-14)
- [x] TODO.md erstellt (2025-11-14)
- [x] CHANGELOG.md vorbereitet (in Arbeit)
- [x] CLAUDE.md für KI-Assistenz erstellt (2025-11-14)

## Hinweise

- Änderungen an der Codebase sollten versioniert werden
- Alle Commit-Nachrichten auf Deutsch verfassen
- Vor größeren Änderungen Branch erstellen
- Tests durchführen vor Merge in main/master
