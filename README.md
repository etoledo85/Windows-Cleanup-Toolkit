# Windows-Cleanup-Toolkit

This PowerShell script helps analyze and clean up temporary files, logs, and dump files on Windows systems. It uses remote sessions and date filters to identify files older than 30 days.

## Features
- Counts files in key system directories
- Filters by age (older than 30 days)
- Supports remote execution via `Invoke-Command`
- Safe structure with optional cleanup blocks

## Usage
1. Run `CleanC.ps1` in PowerShell
2. Enter the target server name and credentials
3. Review file counts before enabling cleanup sections

## Requirements
- PowerShell 5.1+
- Remote access enabled
- Administrator privileges

## Author
etoledo85 — Senior Windows Server Administrator
