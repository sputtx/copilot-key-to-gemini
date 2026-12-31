<#
.SYNOPSIS
    Compiles and installs CopilotToGemini locally for the current Windows user (no admin rights required).
.PARAMETER Minimize
    Optional. Minimize Gemini to the taskbar instead of closing it to the system tray.
#>
param(
    [switch]$Minimize
)

$ErrorActionPreference = 'Stop'

$sourceFile = Join-Path $PSScriptRoot 'CopilotToGemini.cs'
if (-not (Test-Path $sourceFile)) {
    throw "Could not find CopilotToGemini.cs next to install.ps1."
}

# Locate built-in .NET Framework C# compiler (ships with Windows 10/11)
$cscCandidates = @(
    "$env:SystemRoot\Microsoft.NET\Framework64\v4.0.30319\csc.exe",
    "$env:SystemRoot\Microsoft.NET\Framework\v4.0.30319\csc.exe"
)
$csc = $cscCandidates | Where-Object { Test-Path $_ } | Select-Object -First 1
if (-not $csc) {
    throw "Could not find .NET Framework csc.exe on this machine."
}

# Check if Google Gemini desktop app is installed
$geminiExe = Join-Path $env:LOCALAPPDATA 'Google\Gemini\Gemini.exe'
if (-not (Test-Path $geminiExe)) {
    Write-Warning "Google Gemini desktop app was not found at '$geminiExe'. Install it first, then press the Copilot key."
}

$installDir = Join-Path $env:LOCALAPPDATA 'Programs\CopilotToGemini'
$targetExe  = Join-Path $installDir 'CopilotToGemini.exe'
$targetSrc  = Join-Path $installDir 'CopilotToGemini.cs'

New-Item -Path $installDir -ItemType Directory -Force | Out-Null

# Stop any existing instance before updating
Get-Process -Name 'CopilotToGemini' -ErrorAction SilentlyContinue | Stop-Process -Force -ErrorAction SilentlyContinue
Start-Sleep -Milliseconds 300

Write-Host "Compiling CopilotToGemini.exe locally..." -ForegroundColor Cyan
& $csc /nologo /target:winexe /optimize+ /reference:System.Windows.Forms.dll /reference:System.Xml.dll /out:$targetExe $sourceFile
if ($LASTEXITCODE -ne 0) {
    throw "Compilation failed with exit code $LASTEXITCODE."
}

Copy-Item -Path $sourceFile -Destination $targetSrc -Force

# Register autostart for current user (no UAC required)
$runKey = 'HKCU:\Software\Microsoft\Windows\CurrentVersion\Run'
$runValue = if ($Minimize) { "`"$targetExe`" --minimize" } else { "`"$targetExe`"" }
Set-ItemProperty -Path $runKey -Name 'CopilotToGemini' -Value $runValue

# Start detached via Explorer so it keeps running cleanly in the background
if ($Minimize) {
    Start-Process -FilePath $targetExe -ArgumentList '--minimize'
} else {
    Start-Process -FilePath 'explorer.exe' -ArgumentList "`"$targetExe`""
}

Start-Sleep -Seconds 1
$proc = Get-Process -Name 'CopilotToGemini' -ErrorAction SilentlyContinue
if ($proc) {
    Write-Host "`nInstalled and running! (PID: $($proc.Id))" -ForegroundColor Green
    Write-Host "Location : $targetExe"
    Write-Host "Mode     : $(if ($Minimize) { 'Minimize to taskbar' } else { 'Close to system tray (default)' })"
    Write-Host "Autostart: Enabled for current user"
    Write-Host "`nPress your Copilot key to toggle Google Gemini!" -ForegroundColor Green
} else {
    Write-Warning "Installed to $targetExe, but the background process was not detected. Try launching it manually."
}
