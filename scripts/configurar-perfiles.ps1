# scripts/configurar-perfiles.ps1
# Aplica perfiles y configuraciones de la modernización de terminal
# Ejecutar desde PowerShell 7

$ErrorActionPreference = 'Stop'
$repoDir = (Get-Location).Path

Write-Host "=== Configurando Terminal Modernization ===" -ForegroundColor Cyan

# 1. Windows Terminal
$wtDir = "$env:LOCALAPPDATA\Programs\Windows Terminal"
New-Item -ItemType Directory -Force -Path $wtDir | Out-Null
New-Item -ItemType File -Force -Path (Join-Path $wtDir ".portable") | Out-Null
Copy-Item "$repoDir\configs\settings.json" "$wtDir\settings\settings.json" -Force
Write-Host "Configuración de Windows Terminal aplicada" -ForegroundColor Green

# 2. PATH de usuario (WT + Oh My Posh)
$wtPath = $wtDir
$ompPath = "$env:LOCALAPPDATA\Programs\oh-my-posh\bin"
$origPath = [Environment]::GetEnvironmentVariable('Path', 'User')
$newPath = "$origPath;$wtPath;$ompPath"
[Environment]::SetEnvironmentVariable('Path', $newPath, 'User')
Write-Host "PATH de usuario actualizado" -ForegroundColor Green

# 3. Oh My Posh
$ompBin = "$env:LOCALAPPDATA\Programs\oh-my-posh\bin"
New-Item -ItemType Directory -Force -Path $ompBin | Out-Null
Copy-Item "$repoDir\downloads\posh-windows-amd64.exe" "$ompBin\oh-my-posh.exe" -Force
$ompThemes = "$env:LOCALAPPDATA\Programs\oh-my-posh\themes"
New-Item -ItemType Directory -Force -Path $ompThemes | Out-Null
Copy-Item "$repoDir\configs\modern-clean.omp.json" "$ompThemes\" -Force
Write-Host "Oh My Posh instalado y tema aplicado" -ForegroundColor Green

# 4. Fuentes MesloLGM Nerd Font
$fontDir = "$env:LOCALAPPDATA\Microsoft\Windows\Fonts"
New-Item -ItemType Directory -Force -Path $fontDir | Out-Null
$fontMap = @{
    'MesloLGMNerdFont-Regular.ttf' = 'MesloLGM Nerd Font Regular'
    'MesloLGMNerdFont-Bold.ttf' = 'MesloLGM Nerd Font Bold'
    'MesloLGMNerdFont-Italic.ttf' = 'MesloLGM Nerd Font Italic'
    'MesloLGMNerdFont-BoldItalic.ttf' = 'MesloLGM Nerd Font Bold Italic'
}
foreach ($f in $fontMap.Keys) {
    $src = Join-Path $repoDir "downloads\fonts\$f"
    $dst = Join-Path $fontDir $f
    if (Test-Path $src) {
        Copy-Item $src $dst -Force
        New-ItemProperty -Path 'HKCU:\Software\Microsoft\Windows NT\CurrentVersion\Fonts' -Name "$($fontMap[$f]) (TrueType)" -Value $dst -PropertyType String -Force | Out-Null
    }
}
Write-Host "Fuentes MesloLGM Nerd Font instaladas" -ForegroundColor Green

# 5. Módulos PowerShell Gallery
Install-Module Terminal-Icons -Repository PSGallery -Scope CurrentUser -Force -ErrorAction Stop
Install-Module posh-git -Repository PSGallery -Scope CurrentUser -Force -ErrorAction Stop
Write-Host "Terminal-Icons y posh-git instalados" -ForegroundColor Green

# 6. Terminal-Icons para PS 5.1
$srcTI = "$HOME\Documents\PowerShell\Modules\Terminal-Icons\0.11.0"
$dstTI = "$HOME\Documents\WindowsPowerShell\Modules\Terminal-Icons"
New-Item -ItemType Directory -Force -Path (Split-Path $dstTI) | Out-Null
Copy-Item $srcTI $dstTI -Recurse -Force

# 7. Perfiles PowerShell
$ps7Profile = "$HOME\Documents\PowerShell\Microsoft.PowerShell_profile.ps1"
Copy-Item "$repoDir\configs\Microsoft.PowerShell_profile.ps1" $ps7Profile -Force

$ps51Profile = "$HOME\Documents\WindowsPowerShell\Microsoft.PowerShell_profile.ps1"
New-Item -ItemType Directory -Force -Path "$HOME\Documents\WindowsPowerShell" | Out-Null
Copy-Item "$repoDir\configs\Microsoft.PowerShell_profile_ps51.ps1" $ps51Profile -Force

Write-Host "=== Configuración completada ===" -ForegroundColor Green
Write-Host "Abre Windows Terminal (wt) y verifica que todo funcione." -ForegroundColor Cyan
