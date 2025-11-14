# Update-Sysinternals

Ein PowerShell-Workflow zum automatischen Herunterladen und Aktualisieren der Sysinternals-Tools von Microsoft.

> **Hinweis:** Dieses Repository ist eine modernisierte Version des Original-Skripts von Jeff Hicks.
> Original-Quelle: https://gist.github.com/jdhitsolutions/f0415db6bc8dc6236fb3

## Übersicht

Dieses Skript synchronisiert automatisch Sysinternals-Tools von der Microsoft Live-Freigabe (`\\live.sysinternals.com\tools`) in einen lokalen Ordner. Es aktualisiert vorhandene Tools auf die neueste Version und lädt neue Tools herunter.

## Version

**Aktuelle Version:** 2.1

## Voraussetzungen

- PowerShell 4.0 oder höher
- WebClient-Dienst muss verfügbar sein
- Netzwerkzugriff auf `\\live.sysinternals.com\tools`

## Installation

1. Repository klonen oder `Update-SysinternalsWorkflow.ps1` herunterladen
2. PowerShell als Administrator öffnen
3. Skript ausführen (siehe Verwendung)

## Verwendung

### Grundlegende Verwendung

```powershell
# Sysinternals-Tools in einen bestimmten Ordner herunterladen
Update-SysInternals -Destination "C:\Tools\Sysinternals"
```

### Mit ausführlicher Ausgabe

```powershell
# Mit Verbose-Ausgabe für detaillierte Informationen
Update-SysInternals -Destination "C:\Tools\Sysinternals" -Verbose
```

### Dateien beim Download anzeigen

```powershell
# Zeigt Dateien an, während sie heruntergeladen werden
Update-SysInternals -Destination "C:\Tools\Sysinternals" -Passthru
```

## Parameter

| Parameter | Typ | Erforderlich | Beschreibung |
|-----------|-----|--------------|--------------|
| `-Destination` | String | Ja | Lokaler Ordnerpfad, in den die Sysinternals-Tools heruntergeladen werden |
| `-Passthru` | Switch | Nein | Zeigt Dateien während des Kopiervorgangs an (Standard: deaktiviert) |

## Funktionsweise

1. **Pfadvalidierung**: Überprüft, ob der Zielordner existiert, erstellt ihn bei Bedarf
2. **WebClient-Dienst**: Prüft und startet den WebClient-Dienst falls notwendig
3. **Dateisynchronisation**:
   - Lädt Liste der Online-Dateien von `\\live.sysinternals.com\tools`
   - Vergleicht lokale Dateien mit Online-Versionen (nach Änderungsdatum)
   - Aktualisiert veraltete Dateien
   - Lädt neue Dateien herunter, die lokal nicht vorhanden sind
   - Verwendet parallele Downloads (bis zu 8 gleichzeitig)
4. **Aufräumen**: Stoppt WebClient-Dienst, falls er vom Skript gestartet wurde

## Fehlerbehandlung

Das Skript bricht ab und gibt einen Fehler zurück, wenn:
- Der Zielordner nicht erstellt werden kann
- Der WebClient-Dienst nicht gefunden wird
- Der WebClient-Dienst nicht gestartet werden kann
- Keine Online-Dateien gefunden werden

## Lizenz

Copyright (c) 2016 JDH Information Technology Solutions, Inc.

Veröffentlicht unter MIT-Lizenz. Siehe Skript-Header für vollständige Lizenzinformationen.

## Quellen

- Original-Gist: https://gist.github.com/jdhitsolutions/f0415db6bc8dc6236fb3
- Weitere PowerShell-Ressourcen: http://jdhitsolutions.com/blog/essential-powershell-resources/

## Haftungsausschluss

**NICHT IN EINER PRODUKTIONSUMGEBUNG VERWENDEN, BIS GRÜNDLICH IN EINER TESTUMGEBUNG GETESTET. VERWENDUNG AUF EIGENE GEFAHR.**
