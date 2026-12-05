# Cómo revertir todos los cambios

Ejecuta este script desde PowerShell 7 para restaurar el estado original de tu sistema.

## Script de reversión

```powershell
$b = "C:\Users\erne\Documents\TerminalModernization-Backup"

Write-Host "=== Revertiendo modernización de terminal ==="

# 1. Restaurar perfiles de PowerShell
if (Test-Path "$b\configs\ps7-profile-original.ps1") {
    Copy-Item "$b\configs\ps7-profile-original.ps1" "$HOME\Documents\PowerShell\Microsoft.PowerShell_profile.ps1" -Force
    Write-Host "Perfil PS7 restaurado"
} else {
    Remove-Item "$HOME\Documents\PowerShell\Microsoft.PowerShell_profile.ps1" -ErrorAction SilentlyContinue
    Write-Host "Perfil PS7 eliminado (no existía originalmente)"
}

if (Test-Path "$b\configs\ps51-profile-original.ps1") {
    Copy-Item "$b\configs\ps51-profile-original.ps1" "$HOME\Documents\WindowsPowerShell\Microsoft.PowerShell_profile.ps1" -Force
    Write-Host "Perfil PS5.1 restaurado"
} else {
    Remove-Item "$HOME\Documents\WindowsPowerShell\Microsoft.PowerShell_profile.ps1" -ErrorAction SilentlyContinue
    Write-Host "Perfil PS5.1 eliminado (no existía originalmente)"
}

# 2. Restaurar configuración de Windows Terminal
$wtSettings = "$env:LOCALAPPDATA\Programs\Windows Terminal\settings\settings.json"
if (Test-Path "$b\configs\wt-settings-original.json") {
    Copy-Item "$b\configs\wt-settings-original.json" $wtSettings -Force
    Write-Host "Configuración WT restaurada"
}

# 3. Desinstalar módulos de PowerShell Gallery
Uninstall-Module Terminal-Icons -AllVersions -ErrorAction SilentlyContinue
Uninstall-Module posh-git -AllVersions -ErrorAction SilentlyContinue
Write-Host "Módulos Terminal-Icons y posh-git desinstalados"

# 4. Eliminar Oh My Posh
Remove-Item "$env:LOCALAPPDATA\Programs\oh-my-posh" -Recurse -Force -ErrorAction SilentlyContinue
Write-Host "Oh My Posh eliminado"

# 5. Quitar fuentes MesloLGM Nerd Font del registro
$fontPath = "HKCU:\Software\Microsoft\Windows NT\CurrentVersion\Fonts"
$fonts = @(
    "MesloLGM Nerd Font Regular (TrueType)"
    "MesloLGM Nerd Font Italic (TrueType)"
    "MesloLGM Nerd Font Bold (TrueType)"
    "MesloLGM Nerd Font Bold Italic (TrueType)"
)
foreach ($n in $fonts) {
    Remove-ItemProperty -Path $fontPath -Name $n -ErrorAction SilentlyContinue
}
Remove-Item "$env:LOCALAPPDATA\Microsoft\Windows\Fonts\MesloLGMNerdFont-*.ttf" -ErrorAction SilentlyContinue
Write-Host "Fuentes MesloLGM Nerd Font eliminadas"

# 6. Restaurar PATH de usuario original
$origPath = Get-Content "$b\configs\user-path-original.txt" -Raw
[Environment]::SetEnvironmentVariable("Path", $origPath, "User")
Write-Host "PATH de usuario restaurado"

# 7. Eliminar carpeta portable de Windows Terminal
Remove-Item "$env:LOCALAPPDATA\Programs\Windows Terminal" -Recurse -Force -ErrorAction SilentlyContinue
Write-Host "Windows Terminal portable eliminado"

# 8. Limpiar carpeta de pruebas Git (opcional)
Remove-Item "$env:TEMP\tm-git-test" -Recurse -Force -ErrorAction SilentlyContinue
Remove-Item "$env:TEMP\tm-git-test-final" -Recurse -Force -ErrorAction SilentlyContinue

Write-Host "=== Reversión completada ==="
Write-Host "Reinicia cualquier consola abierta para que los cambios surtan efecto."
```

## Ubicación de los backups

Todos los backups se encuentran en:  
`C:\Users\erne\Documents\TerminalModernization-Backup\`

Contenido:
- `configs/` — configuraciones originales (WT, perfiles, fuentes HKCU, PATH de usuario)
- `downloads/` — instaladores descargados (para referencia)
- `logs/` — resultados de validación
- `env-original.txt` — variables de entorno originales
- `os-original.txt` — información del sistema original
- `psmodules-original.txt` — módulos de PowerShell originales

## Nota

Después de revertir, Windows Terminal, Oh My Posh, Terminal-Icons y posh-git ya no estarán activos. PowerShell y CMD volverán a su comportamiento original. No es necesario reiniciar el equipo, solo cerrar y volver a abrir las consolas.
