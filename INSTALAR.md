# Guía detallada de instalación

Este documento explica paso a paso cómo instalar y configurar la modernización de terminal en Windows 10.

## Paso 0: Auditoría previa (ya realizada)

Antes de instalar, se verificó:
- Windows 10 Pro 22H2, build 19045.6466, x64
- PowerShell 7.5.4 ya instalado (firma Microsoft válida)
- Windows Terminal NO estaba instalado
- Git 2.46.2, Node 24.14.1, Python 3.9.6, Java 21, VS Code ya presentes

## Paso 1: Crear directorio de trabajo y backup

```powershell
$repoDir = "C:\Users\erne\Documents\TerminalModernization-GitHubRepo"
$bkDir = "C:\Users\erne\Documents\TerminalModernization-Backup"
New-Item -ItemType Directory -Force -Path "$bkDir\configs" | Out-Null
New-Item -ItemType Directory -Force -Path "$bkDir\downloads" | Out-Null
New-Item -ItemType Directory -Force -Path "$bkDir\logs" | Out-Null

# Guardar estado original
Get-ChildItem Env: | Sort-Object Name | Out-File "$bkDir\env-original.txt" -Encoding utf8
Get-ComputerInfo | Select-Object WindowsProductName,WindowsVersion,OsBuildNumber,OsArchitecture | Out-File "$bkDir\os-original.txt" -Encoding utf8
```

## Paso 2: Instalar Windows Terminal (portable/ZIP)

Descargar desde el repositorio oficial de Microsoft:
```
https://github.com/microsoft/terminal/releases/download/v1.25.3131.0/Microsoft.WindowsTerminal_1.25.3131.0_x64.zip
```

Verificar SHA256 del archivo descargado.

Extraer en: `%LOCALAPPDATA%\Programs\Windows Terminal`

Crear marcador de modo portable:
```powershell
New-Item -ItemType File -Force -Path "$env:LOCALAPPDATA\Programs\Windows Terminal\.portable"
```

Agregar al PATH de usuario:
```powershell
$wtPath = "$env:LOCALAPPDATA\Programs\Windows Terminal"
$origPath = [Environment]::GetEnvironmentVariable('Path', 'User')
if ($origPath -notlike "*$wtPath*") {
    [Environment]::SetEnvironmentVariable('Path', "$origPath;$wtPath", 'User')
}
```

Verificar firma digital:
```powershell
Get-AuthenticodeSignature "$env:LOCALAPPDATA\Programs\Windows Terminal\WindowsTerminal.exe"
```
Debe mostrar `Status: Valid` y `Signer: CN=Microsoft Corporation`.

## Paso 3: Instalar Oh My Posh

Descargar desde el repositorio oficial:
```
https://github.com/JanDeDobbeleer/oh-my-posh/releases/download/v33.4.2/posh-windows-amd64.exe
```

Verificar SHA256 contra `checksums.txt` oficial:
```
7b1b5ad40df59c2fe39eb87edb44b335f5d006634d521ad02d17886f585c4aa4  posh-windows-amd64.exe
```

Instalar en: `%LOCALAPPDATA%\Programs\oh-my-posh\bin\oh-my-posh.exe`

Agregar al PATH de usuario:
```powershell
$ompPath = "$env:LOCALAPPDATA\Programs\oh-my-posh\bin"
$origPath = [Environment]::GetEnvironmentVariable('Path', 'User')
if ($origPath -notlike "*$ompPath*") {
    [Environment]::SetEnvironmentVariable('Path', "$origPath;$wtPath;$ompPath", 'User')
}
```

Verificar firma digital:
```powershell
Get-AuthenticodeSignature "$env:LOCALAPPDATA\Programs\oh-my-posh\bin\oh-my-posh.exe"
```
Debe mostrar `Status: Valid` y `Signer: CN=Jan Joris De Dobbeleer`.

Copiar tema:
```powershell
$themesDir = "$env:LOCALAPPDATA\Programs\oh-my-posh\themes"
New-Item -ItemType Directory -Force -Path $themesDir | Out-Null
Copy-Item "configs/modern-clean.omp.json" "$themesDir\" -Force
```

## Paso 4: Instalar fuente MesloLGM Nerd Font

Descargar desde el repositorio oficial de Nerd Fonts:
```
https://github.com/ryanoasis/nerd-fonts/releases/download/v3.5.1/Meslo.tar.xz
```

Verificar SHA256 contra `SHA-256.txt` oficial.

Extraer los 4 archivos MesloLGMNerdFont-* .ttf y copiarlos a:  
`%LOCALAPPDATA%\Microsoft\Windows\Fonts\`

Registrar en el registro (usuario actual):
```powershell
$fontPath = "$env:LOCALAPPDATA\Microsoft\Windows\Fonts"
$map = @{
    'MesloLGMNerdFont-Regular.ttf' = 'MesloLGM Nerd Font Regular'
    'MesloLGMNerdFont-Bold.ttf' = 'MesloLGM Nerd Font Bold'
    'MesloLGMNerdFont-Italic.ttf' = 'MesloLGM Nerd Font Italic'
    'MesloLGMNerdFont-BoldItalic.ttf' = 'MesloLGM Nerd Font Bold Italic'
}
foreach ($f in $map.Keys) {
    $regName = "$($map[$f]) (TrueType)"
    $regValue = Join-Path $fontPath $f
    New-ItemProperty -Path 'HKCU:\Software\Microsoft\Windows NT\CurrentVersion\Fonts' -Name $regName -Value $regValue -PropertyType String -Force | Out-Null
}
```

## Paso 5: Instalar Terminal-Icons y posh-git

Desde PowerShell Gallery (repositorio oficial de PowerShell):

```powershell
Install-Module Terminal-Icons -Repository PSGallery -Scope CurrentUser -Force
Install-Module posh-git -Repository PSGallery -Scope CurrentUser -Force
```

Terminal-Icons no tiene dependencias. posh-git tampoco.

Copiar Terminal-Icons al ámbito de Windows PowerShell 5.1 también:
```powershell
$src = "$HOME\Documents\PowerShell\Modules\Terminal-Icons\0.11.0"
$dst = "$HOME\Documents\WindowsPowerShell\Modules\Terminal-Icons"
New-Item -ItemType Directory -Force -Path (Split-Path $dst) | Out-Null
Copy-Item $src $dst -Recurse -Force
```

## Paso 6: Aplicar configuraciones

### Windows Terminal
```powershell
$wtSettings = "$env:LOCALAPPDATA\Programs\Windows Terminal\settings\settings.json"
Copy-Item "configs\settings.json" $wtSettings -Force
```

### Perfil PowerShell 7
```powershell
$ps7Profile = "$HOME\Documents\PowerShell\Microsoft.PowerShell_profile.ps1"
Copy-Item "configs\Microsoft.PowerShell_profile.ps1" $ps7Profile -Force
```

### Perfil Windows PowerShell 5.1
```powershell
$ps51Profile = "$HOME\Documents\WindowsPowerShell\Microsoft.PowerShell_profile.ps1"
New-Item -ItemType Directory -Force -Path "$HOME\Documents\WindowsPowerShell" | Out-Null
Copy-Item "configs\Microsoft.PowerShell_profile_ps51.ps1" $ps51Profile -Force
```

## Paso 7: Validación

Abrir Windows Terminal y verificar:
1. Inicia sin errores
2. Perfil predeterminado: PowerShell 7
3. Prompt muestra Oh My Posh con usuario, ruta y Git
4. `dir` muestra iconos de Terminal-Icons
5. `Tab` activa autocompletado de PSReadLine
6. CMD disponible como perfil secundario

---

## Notas importantes

- No se utiliza Microsoft Store.
- No se utiliza winget.
- No se utiliza Chocolatey ni Scoop.
- No se desactiva Windows Defender, UAC ni SmartScreen.
- No se modifica el registro para redirigir `cmd.exe` a Windows Terminal (eso sería inestable).
- CMD permanece intacto y sin cambios.
