# CLAUDE.md

This file provides guidance to Claude Code (claude.ai/code) when working with code in this repository.

## Repository Overview

This repository contains a PowerShell workflow script that automates downloading and updating Sysinternals tools from Microsoft's live.sysinternals.com network share to a local folder.

## Key Script Components

### Main Workflow: Update-SysInternals (Update-SysinternalsWorkflow.ps1)

The script is structured as a PowerShell workflow (requires PowerShell 4.0+) with multiple sequential `Sequence` blocks that execute in order:

1. **Path Validation Sequence** (lines 45-68): Validates the destination path and creates it if it doesn't exist
2. **WebClient Service Check Sequence** (lines 70-82): Verifies the WebClient service is available
3. **WebClient Service Start Sequence** (lines 84-111): Starts the WebClient service if stopped, tracks whether it was started by the workflow using `$workflow:Stopped` variable
4. **File Synchronization Sequence** (lines 113-166): The main update logic that:
   - Gets the current local files
   - Downloads the list of online files from `\\live.sysinternals.com\tools`
   - Uses parallel `foreach -parallel -throttle 8` to update existing files that have newer versions
   - Compares local vs online files and downloads missing files in parallel
   - Stops WebClient service if the workflow started it

### Parameters

- **$Destination** (mandatory): The local folder path where Sysinternals tools will be stored
- **-Passthru** (switch): When set, displays files as they are copied (default: false)

## Running the Script

```powershell
# Basic usage - update tools to a specific folder
Update-SysInternals -Destination "C:\Tools\Sysinternals"

# With verbose output
Update-SysInternals -Destination "C:\Tools\Sysinternals" -Verbose

# Show files as they are downloaded
Update-SysInternals -Destination "C:\Tools\Sysinternals" -Passthru
```

## Important Technical Details

### Workflow-Specific Behavior

- This is a PowerShell **Workflow**, not a standard function, which enables parallel processing and remote execution capabilities
- Uses `$workflow:` scope for variables that need to persist across sequence blocks (e.g., `$workflow:Stopped`)
- Parallel downloads use `-throttle 8` to download up to 8 files simultaneously

### Dependencies

- Requires PowerShell 4.0 or later
- Requires WebClient service to be available (used for accessing UNC network paths like `\\live.sysinternals.com`)
- Network access to `\\live.sysinternals.com\tools`

### Update Logic

The script performs two types of updates:
1. **Updates**: Compares LastWriteTime.date of existing local files against online versions and downloads if online version is newer
2. **New Files**: Downloads files that exist online but not locally

### Error Handling

The workflow will abort and return early if:
- Destination folder cannot be created
- WebClient service is not found
- WebClient service cannot be started
- No online files are found from live.sysinternals.com

## Project Management and Documentation

### Language Convention: GERMAN

**IMPORTANT**: All work in this repository must follow German language conventions:

- **Code Comments**: All code comments must be in German
- **Git Commits**: All commit messages must be in German
- **Documentation**: All documentation files are maintained in German
- **Variable Names**: Can remain in English for code compatibility, but comments explaining them should be in German

### Project Files

- **README.md**: Main project documentation in German
- **CHANGELOG.md**: Version history following [Keep a Changelog](https://keepachangelog.com/de/1.0.0/) format in German
- **TODO.md**: Planned features and improvements in German
- **CLAUDE.md**: This file - guidance for AI assistants

### Versioning

Current version: **2.1** (as of 2016-02-15)

When making changes:
1. Update version number in script header comment
2. Document all changes in CHANGELOG.md under appropriate category (Hinzugefügt, Geändert, Behoben, etc.)
3. Update TODO.md to reflect completed tasks
4. Use German commit messages following format: "Feature: Beschreibung" or "Bugfix: Beschreibung"

### Git Commit Message Format (German)

```
<Typ>: <Kurzbeschreibung>

<Detaillierte Beschreibung falls nötig>
```

Types (Typen):
- **Feature**: Neue Funktionalität
- **Bugfix**: Fehlerbehebung
- **Doku**: Dokumentationsänderungen
- **Refactor**: Code-Umstrukturierung ohne Funktionsänderung
- **Test**: Test-bezogene Änderungen
- **Chore**: Wartungsarbeiten

Example:
```
Feature: Logging-Funktionalität hinzugefügt

Fügt ein detailliertes Logging-System hinzu, das alle Download-
Aktivitäten mit Zeitstempel in eine Log-Datei schreibt.
```

## Development Workflow

1. Check TODO.md for planned tasks
2. Create feature branch if making significant changes
3. Make changes with German comments
4. Update CHANGELOG.md under [Unveröffentlicht] section
5. Test thoroughly
6. Commit with German commit message
7. Update version number when releasing
