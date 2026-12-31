<#
.SYNOPSIS
    Stops CopilotToGemini, removes autostart, and deletes installed files.
#>

$ErrorActionPreference = 'SilentlyContinue'

Write-Host "Stopping CopilotToGemini..." -ForegroundColor Cyan
Get-Process -Name 'CopilotToGemini' | Stop-Process -Force
Start-Sleep -Milliseconds 300

$runKey = 'HKCU:\Software\Microsoft\Windows\CurrentVersion\Run'
if (Get-ItemProperty -Path $runKey -Name 'CopilotToGemini') {
    Remove-ItemProperty -Path $runKey -Name 'CopilotToGemini'
    Write-Host "Removed autostart entry." -ForegroundColor Green
}

$installDir = Join-Path $env:LOCALAPPDATA 'Programs\CopilotToGemini'
if (Test-Path $installDir) {
    Remove-Item -Path $installDir -Recurse -Force
    Write-Host "Removed $installDir." -ForegroundColor Green
}

Write-Host "`nCopilotToGemini has been completely uninstalled." -ForegroundColor Green
