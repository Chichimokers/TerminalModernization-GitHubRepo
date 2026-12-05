# Perfil basico para Windows PowerShell 5.1 - Terminal Modernization
$ompExe = Join-Path $env:LOCALAPPDATA 'Programs\oh-my-posh\bin\oh-my-posh.exe'
$ompTheme = Join-Path $env:LOCALAPPDATA 'Programs\oh-my-posh\themes\modern-clean.omp.json'
if (Get-Module -ListAvailable -Name Terminal-Icons) { Import-Module Terminal-Icons -ErrorAction SilentlyContinue }
if (Test-Path $ompExe) {
    if (Test-Path $ompTheme) { (& $ompExe init powershell --config $ompTheme) | Invoke-Expression }
    else { (& $ompExe init powershell) | Invoke-Expression }
}
function .. { Set-Location .. }
function ... { Set-Location ../.. }
function ll { Get-ChildItem -Force @args }
