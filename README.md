# Update-Sysinternals

Ein PowerShell-Workflow zum automatischen Herunterladen und Aktualisieren der Sysinternals-Tools von Microsoft.

> **Hinweis:** Dieses Repository ist eine modernisierte Version des Original-Skripts von Jeff Hicks.
> Original-Quelle: https://gist.github.com/jdhitsolutions/f0415db6bc8dc6236fb3

## Übersicht

Dieses Skript synchronisiert automatisch Sysinternals-Tools von der Microsoft Live-Freigabe (`\\live.sysinternals.com\tools`) in einen lokalen Ordner. Es aktualisiert vorhandene Tools auf die neueste Version und lädt neue Tools herunter.

## Version

**Aktuelle Version:** 3.0

## Welches Skript soll ich verwenden?

Dieses Repository enthält zwei Versionen:

### ✅ **Update-Sysinternals.ps1** (Version 3.0) - EMPFOHLEN
- **PowerShell 7+** erforderlich
- Moderne Funktion (kein Workflow)
- HTTPS-Downloads (keine WebDAV-Abhängigkeit)
- Keine zusätzlichen Dienste erforderlich
- Deutsche Code-Kommentare

### 🔧 **Update-SysinternalsWorkflow.ps1** (Version 2.1) - Legacy
- **PowerShell 5.1** erforderlich (funktioniert NICHT mit PowerShell 7+)
- PowerShell Workflow (veraltet)
- WebDAV über `\\live.sysinternals.com`
- Benötigt WebClient-Dienst

**Empfehlung:** Verwenden Sie die neue Version 3.0 mit PowerShell 7!

## Voraussetzungen

### Für Version 3.0 (Update-Sysinternals.ps1)
- PowerShell 7.0 oder höher
- Internetverbindung zu `https://live.sysinternals.com`

### Für Version 2.1 (Update-SysinternalsWorkflow.ps1)
- PowerShell 5.1 (funktioniert NICHT mit PowerShell 7+)
- WebClient-Dienst muss verfügbar sein
- Netzwerkzugriff auf `\\live.sysinternals.com\tools`

## Installation

### Option 1: Von GitHub klonen (empfohlen)

```bash
git clone https://github.com/DEIN-USERNAME/Update-Sysinternals.git
cd Update-Sysinternals
```

### Option 2: Direkt herunterladen

Laden Sie die gewünschte Skript-Version herunter:
- `Update-Sysinternals.ps1` (Version 3.0, PowerShell 7+)
- `Update-SysinternalsWorkflow.ps1` (Version 2.1, PowerShell 5.1)

## Verwendung

### Version 3.0 (Update-Sysinternals.ps1)

#### Grundlegende Verwendung

```powershell
# Skript importieren
. .\Update-Sysinternals.ps1

# Sysinternals-Tools in einen bestimmten Ordner herunterladen
Update-Sysinternals -Destination "C:\Tools\Sysinternals"
```

#### Mit ausführlicher Ausgabe

```powershell
# Mit Verbose-Ausgabe für detaillierte Informationen
Update-Sysinternals -Destination "C:\Tools\Sysinternals" -Verbose
```

#### Dateien beim Download anzeigen

```powershell
# Zeigt Dateien an, während sie heruntergeladen werden
Update-Sysinternals -Destination "C:\Tools\Sysinternals" -Passthru
```

#### Parallele Downloads anpassen

```powershell
# Anzahl paralleler Downloads auf 16 erhöhen (Standard: 8)
Update-Sysinternals -Destination "C:\Tools\Sysinternals" -ThrottleLimit 16
```

### Version 2.1 (Update-SysinternalsWorkflow.ps1) - Legacy

```powershell
# Sysinternals-Tools in einen bestimmten Ordner herunterladen
Update-SysInternals -Destination "C:\Tools\Sysinternals"

# Mit Verbose-Ausgabe
Update-SysInternals -Destination "C:\Tools\Sysinternals" -Verbose

# Dateien beim Download anzeigen
Update-SysInternals -Destination "C:\Tools\Sysinternals" -Passthru
```

## Parameter

### Version 3.0 (Update-Sysinternals.ps1)

| Parameter | Typ | Erforderlich | Standard | Beschreibung |
|-----------|-----|--------------|----------|--------------|
| `-Destination` | String | Ja | - | Lokaler Ordnerpfad, in den die Sysinternals-Tools heruntergeladen werden |
| `-Passthru` | Switch | Nein | `$false` | Zeigt heruntergeladene Dateien in der Ausgabe an |
| `-ThrottleLimit` | Int | Nein | `8` | Maximale Anzahl paralleler Downloads (1-32) |

### Version 2.1 (Update-SysinternalsWorkflow.ps1)

| Parameter | Typ | Erforderlich | Standard | Beschreibung |
|-----------|-----|--------------|----------|--------------|
| `-Destination` | String | Ja | - | Lokaler Ordnerpfad, in den die Sysinternals-Tools heruntergeladen werden |
| `-Passthru` | Switch | Nein | `$false` | Zeigt Dateien während des Kopiervorgangs an |

## Funktionsweise

### Version 3.0 (Update-Sysinternals.ps1)

1. **Pfadvalidierung**: Überprüft, ob der Zielordner existiert, erstellt ihn bei Bedarf
2. **Online-Dateiliste abrufen**:
   - Lädt HTML von `https://live.sysinternals.com`
   - Parst Links zu Tool-Dateien (.exe, .sys, .dll, .chm, etc.)
3. **Lokale Dateien erfassen**: Liest aktuelle Tool-Dateien aus Zielordner
4. **Updates parallel prüfen und herunterladen**:
   - Vergleicht LastModified-Datum von lokalen und Online-Dateien
   - Lädt nur neuere Versionen herunter
   - Verwendet parallele Downloads (Standard: 8, konfigurierbar)
5. **Neue Dateien herunterladen**:
   - Identifiziert fehlende Tools
   - Lädt diese parallel herunter

### Version 2.1 (Update-SysinternalsWorkflow.ps1) - Legacy

1. **Pfadvalidierung**: Überprüft, ob der Zielordner existiert, erstellt ihn bei Bedarf
2. **WebClient-Dienst**: Prüft und startet den WebClient-Dienst falls notwendig
3. **Dateisynchronisation**:
   - Lädt Liste der Online-Dateien von `\\live.sysinternals.com\tools`
   - Vergleicht lokale Dateien mit Online-Versionen (nach Änderungsdatum)
   - Aktualisiert veraltete Dateien
   - Lädt neue Dateien herunter, die lokal nicht vorhanden sind
   - Verwendet parallele Downloads (fest: 8)
4. **Aufräumen**: Stoppt WebClient-Dienst, falls er vom Skript gestartet wurde

## Fehlerbehandlung

### Version 3.0
Das Skript gibt Warnungen aus und macht weiter, wenn:
- Einzelne Dateien nicht heruntergeladen werden können
- Das HTML-Format der Website sich geändert hat

Das Skript bricht ab, wenn:
- Der Zielordner nicht erstellt werden kann
- Die Online-Dateiliste nicht abgerufen werden kann

### Version 2.1 (Legacy)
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
