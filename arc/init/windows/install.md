# Windows Setup

Requires PowerShell 5.1+ and either `winget` (built into Windows 10/11) or `choco`.

## Install
Open PowerShell as Administrator from the repo root and run:

```powershell
Set-ExecutionPolicy Bypass -Scope Process -Force
.\arc\init\windows\install.ps1