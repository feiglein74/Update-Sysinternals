#requires -version 7.0

<#
.SYNOPSIS
    PowerShell-Funktion zum automatischen Herunterladen und Aktualisieren der Sysinternals-Tools von Microsoft.

.DESCRIPTION
    Dieses Skript synchronisiert Sysinternals-Tools von https://live.sysinternals.com in einen lokalen Ordner.
    Es aktualisiert vorhandene Tools auf die neueste Version und lädt neue Tools herunter.

    Version 3.0 - Modernisierte Version mit PowerShell 7+ Unterstützung
    - Workflow durch normale Funktion ersetzt
    - WebDAV durch HTTPS-Downloads ersetzt
    - Parallele Downloads mit modernen PowerShell-Features
    - Deutsche Code-Kommentare

    Basierend auf dem Original-Skript von Jeff Hicks (Version 2.1, 2016):
    https://gist.github.com/jdhitsolutions/f0415db6bc8dc6236fb3

.PARAMETER Destination
    Der lokale Ordnerpfad, in den die Sysinternals-Tools heruntergeladen werden.

.PARAMETER Passthru
    Wenn gesetzt, werden heruntergeladene Dateien in der Ausgabe angezeigt.

.PARAMETER ThrottleLimit
    Maximale Anzahl paralleler Downloads (Standard: 8).

.EXAMPLE
    Update-Sysinternals -Destination "C:\Tools\Sysinternals"

    Lädt alle Sysinternals-Tools nach C:\Tools\Sysinternals herunter und aktualisiert veraltete Versionen.

.EXAMPLE
    Update-Sysinternals -Destination "C:\Tools\Sysinternals" -Verbose -Passthru

    Lädt Tools mit ausführlicher Ausgabe herunter und zeigt heruntergeladene Dateien an.

.NOTES
    Dateiname:      Update-Sysinternals.ps1
    Version:        3.0
    Autor:          Modernisiert für PowerShell 7
    Original-Autor: Jeff Hicks (JDH Information Technology Solutions, Inc.)
    Letzte Änderung: 2025-11-14
    Lizenz:         MIT

    Changelog:
    3.0 (2025-11-14)
    - PowerShell 7+ Kompatibilität
    - Workflow durch normale Funktion ersetzt
    - WebDAV durch HTTPS-Downloads ersetzt
    - ForEach-Object -Parallel statt workflow foreach -parallel
    - Keine WebClient-Dienst-Abhängigkeit mehr
    - Deutsche Code-Kommentare
    - HTML-Parsing für Dateiliste statt WebDAV

    2.1 (2016-02-15) - Original von Jeff Hicks
    - Detaillierte Fortschrittsinformationen
    - Passthru-Parameter hinzugefügt

.LINK
    https://gist.github.com/jdhitsolutions/f0415db6bc8dc6236fb3

.LINK
    https://live.sysinternals.com

#>

function Update-Sysinternals {
    [CmdletBinding()]
    param(
        [Parameter(Position = 0, Mandatory, HelpMessage = "Geben Sie einen Ordnerpfad ein")]
        [Alias("Path")]
        [string]$Destination,

        [Parameter()]
        [switch]$Passthru,

        [Parameter()]
        [ValidateRange(1, 32)]
        [int]$ThrottleLimit = 8
    )

    begin {
        Write-Verbose "Update-Sysinternals v3.0 gestartet"

        # Basis-URL für Sysinternals Live
        $baseUrl = "https://live.sysinternals.com"

        # Temporäre Datei für HTML-Parsing
        $tempHtml = Join-Path $env:TEMP "sysinternals-list.html"
    }

    process {
        # ==========================================
        # Schritt 1: Zielordner validieren/erstellen
        # ==========================================
        Write-Verbose "Validiere Zielordner: $Destination"

        if (Test-Path -Path $Destination) {
            Write-Verbose "Zielordner existiert bereits: $Destination"
        }
        else {
            try {
                Write-Verbose "Erstelle Zielordner: $Destination"
                New-Item -Path $Destination -ItemType Directory -ErrorAction Stop | Out-Null
                Write-Verbose "Zielordner erfolgreich erstellt"
            }
            catch {
                Write-Error "Fehler beim Erstellen des Zielordners: $($_.Exception.Message)"
                return
            }
        }

        # ==========================================
        # Schritt 2: Liste der Online-Dateien abrufen
        # ==========================================
        Write-Verbose "Rufe Liste der Online-Dateien ab von $baseUrl"

        try {
            # HTML-Seite herunterladen
            $response = Invoke-WebRequest -Uri $baseUrl -UseBasicParsing -ErrorAction Stop

            # Links zu .exe, .sys, .dll, .chm und anderen Tool-Dateien extrahieren
            $webFiles = $response.Links |
                Where-Object { $_.href -match '\.(exe|sys|dll|chm|hlp|cnt)$' } |
                ForEach-Object {
                    [PSCustomObject]@{
                        Name = $_.href
                        Url  = "$baseUrl/$($_.href)"
                    }
                } |
                Sort-Object Name -Unique

            if (-not $webFiles) {
                Write-Error "Keine Online-Dateien gefunden. Möglicherweise hat sich das Format der Website geändert."
                return
            }

            Write-Verbose "Es wurden $($webFiles.Count) Online-Dateien gefunden"
        }
        catch {
            Write-Error "Fehler beim Abrufen der Online-Dateiliste: $($_.Exception.Message)"
            return
        }

        # ==========================================
        # Schritt 3: Aktuelle lokale Dateien abrufen
        # ==========================================
        Write-Verbose "Rufe aktuelle lokale Dateien ab aus: $Destination"

        $currentFiles = Get-ChildItem -Path $Destination -File -ErrorAction SilentlyContinue |
            Where-Object { $_.Extension -match '\.(exe|sys|dll|chm|hlp|cnt)$' }

        Write-Verbose "Es wurden $($currentFiles.Count) lokale Dateien gefunden"

        # ==========================================
        # Schritt 4: Aktualisierungen prüfen und herunterladen
        # ==========================================
        Write-Verbose "Prüfe auf Aktualisierungen für vorhandene Dateien..."

        $updateCount = 0
        $currentFiles | ForEach-Object -ThrottleLimit $ThrottleLimit -Parallel {
            $localFile = $_
            $webFiles = $using:webFiles
            $baseUrl = $using:baseUrl
            $Destination = $using:Destination
            $Passthru = $using:Passthru
            $VerbosePreference = $using:VerbosePreference

            # Entsprechende Online-Datei finden
            $onlineFile = $webFiles | Where-Object { $_.Name -eq $localFile.Name }

            if ($onlineFile) {
                try {
                    # Metadaten der Online-Datei abrufen (nur Header, kein Download)
                    $headResponse = Invoke-WebRequest -Uri $onlineFile.Url -Method Head -UseBasicParsing -ErrorAction Stop

                    # LastModified aus Header extrahieren
                    if ($headResponse.Headers['Last-Modified']) {
                        $onlineLastModified = [DateTime]::ParseExact(
                            $headResponse.Headers['Last-Modified'],
                            'ddd, dd MMM yyyy HH:mm:ss GMT',
                            [System.Globalization.CultureInfo]::InvariantCulture
                        )

                        # Vergleiche Änderungsdatum (nur Datum, ohne Zeit)
                        if ($onlineLastModified.Date -gt $localFile.LastWriteTime.Date) {
                            Write-Verbose "Aktualisierung gefunden für: $($localFile.Name)"

                            # Datei herunterladen
                            $outFile = Join-Path $Destination $localFile.Name
                            Invoke-WebRequest -Uri $onlineFile.Url -OutFile $outFile -UseBasicParsing -ErrorAction Stop

                            # LastWriteTime auf Online-Datum setzen
                            (Get-Item $outFile).LastWriteTime = $onlineLastModified

                            if ($Passthru) {
                                Get-Item $outFile
                            }

                            Write-Verbose "Aktualisiert: $($localFile.Name)"
                        }
                    }
                }
                catch {
                    Write-Warning "Fehler beim Aktualisieren von $($localFile.Name): $($_.Exception.Message)"
                }
            }
        }

        # ==========================================
        # Schritt 5: Neue Dateien herunterladen
        # ==========================================
        Write-Verbose "Prüfe auf neue Dateien, die lokal nicht vorhanden sind..."

        $currentFileNames = $currentFiles | Select-Object -ExpandProperty Name
        $missingFiles = $webFiles | Where-Object { $_.Name -notin $currentFileNames }

        Write-Verbose "Es wurden $($missingFiles.Count) neue Dateien gefunden"

        $missingFiles | ForEach-Object -ThrottleLimit $ThrottleLimit -Parallel {
            $file = $_
            $Destination = $using:Destination
            $Passthru = $using:Passthru
            $VerbosePreference = $using:VerbosePreference

            try {
                Write-Verbose "Lade neue Datei herunter: $($file.Name)"

                $outFile = Join-Path $Destination $file.Name
                $response = Invoke-WebRequest -Uri $file.Url -OutFile $outFile -UseBasicParsing -PassThru -ErrorAction Stop

                # LastWriteTime setzen, falls verfügbar
                if ($response.Headers['Last-Modified']) {
                    $lastModified = [DateTime]::ParseExact(
                        $response.Headers['Last-Modified'],
                        'ddd, dd MMM yyyy HH:mm:ss GMT',
                        [System.Globalization.CultureInfo]::InvariantCulture
                    )
                    (Get-Item $outFile).LastWriteTime = $lastModified
                }

                if ($Passthru) {
                    Get-Item $outFile
                }

                Write-Verbose "Heruntergeladen: $($file.Name)"
            }
            catch {
                Write-Warning "Fehler beim Herunterladen von $($file.Name): $($_.Exception.Message)"
            }
        }

        Write-Verbose "Sysinternals Update abgeschlossen"
    }

    end {
        Write-Verbose "Update-Sysinternals beendet"
    }
}

# Export der Funktion
Export-ModuleMember -Function Update-Sysinternals

<#
MIT License

Copyright (c) 2016 JDH Information Technology Solutions, Inc. (Original)
Copyright (c) 2025 Modernisierte Version

Permission is hereby granted, free of charge, to any person obtaining a copy
of this software and associated documentation files (the "Software"), to deal
in the Software without restriction, including without limitation the rights
to use, copy, modify, merge, publish, distribute, sublicense, and/or sell
copies of the Software, and to permit persons to whom the Software is
furnished to do so, subject to the following conditions:

The above copyright notice and this permission notice shall be included in
all copies or substantial portions of the Software.

THE SOFTWARE IS PROVIDED "AS IS", WITHOUT WARRANTY OF ANY KIND, EXPRESS OR
IMPLIED, INCLUDING BUT NOT LIMITED TO THE WARRANTIES OF MERCHANTABILITY,
FITNESS FOR A PARTICULAR PURPOSE AND NONINFRINGEMENT. IN NO EVENT SHALL THE
AUTHORS OR COPYRIGHT HOLDERS BE LIABLE FOR ANY CLAIM, DAMAGES OR OTHER
LIABILITY, WHETHER IN AN ACTION OF CONTRACT, TORT OR OTHERWISE, ARISING FROM,
OUT OF OR IN CONNECTION WITH THE SOFTWARE OR THE USE OR OTHER DEALINGS IN
THE SOFTWARE.
#>
