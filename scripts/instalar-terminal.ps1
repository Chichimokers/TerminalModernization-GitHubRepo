# scripts/instalar-terminal.ps1
# Descarga e instala los componentes de la modernización de terminal
# Ejecutar desde PowerShell 7

$ErrorActionPreference = 'Stop'
$repoDir = $PSScriptRoot | Split-Object -Parent 2>$null # Ruta del repositorio
if (-not $repoDir) { $repoDir = (Get-Location).Path }
$downloadsDir = Join-Path $repoDir "downloads"
New-Item -ItemType Directory -Force -Path $downloadsDir | Out-Null

Write-Host "=== Instalador de Terminal Modernization - Windows 10 ===" -ForegroundColor Cyan

# Función para descargar con verificación de firma/hash
function Descargar-Verificar {
    param(
        [string]$Url,
        [string]$Destino,
        [string]$HashEsperado = $null,
        [string]$Nombre = "archivo"
    )
    Write-Host "Descargando $Nombre..." -ForegroundColor Yellow
    Invoke-WebRequest -Uri $Url -OutFile $destino -UseBasicParsing -TimeoutSec 120
    if ($HashEsperado) {
        $real = (Get-FileHash $destino -Algorithm SHA256).Hash
        if ($real -ne $HashEsperado) {
            Write-Error "SHA256 no coincide para $Nombre. Esperado: $HashEsperado, Obtenido: $real"
        } else {
            Write-Host "SHA256 verificado OK para $Nombre" -ForegroundColor Green
        }
    }
    Write-Host "$Nombre descargado: $destino" -ForegroundColor Green
}

# 1. Windows Terminal ZIP
$wtUrl = "https://github.com/microsoft/terminal/releases/download/v1.25.3131.0/Microsoft.WindowsTerminal_1.25.3131.0_x64.zip"
$wtDest = Join-Path $downloadsDir "Microsoft.WindowsTerminal_1.25.3131.0_x64.zip"
Descargar-Verificar -Url $wtUrl -Destino $wtDest -Nombre "Windows Terminal ZIP"

# 2. Oh My Posh
$ompUrl = "https://github.com/JanDeDobbeleer/oh-my-posh/releases/download/v33.4.2/posh-windows-amd64.exe"
$ompDest = Join-Path $downloadsDir "posh-windows-amd64.exe"
$ompHash = "7b1b5ad40df59c2fe39eb87edb44b335f5d006634d521ad02d17886f585c4aa4"
Descargar-Verificar -Url $ompUrl -Destino $ompDest -HashEsperado $ompHash -Nombre "Oh My Posh"

# 3. Oh My Posh checksums
$ompCkUrl = "https://raw.githubusercontent.com/JanDeDobbeleer/oh-my-posh/v33.4.2/checksums.txt"
$ompCkDest = Join-Path $downloadsDir "omp-checksums.txt"
Invoke-WebRequest -Uri $ompCkUrl -OutFile $ompCkDest -UseBasicParsing

# 4. Meslo Nerd Font
$nfUrl = "https://github.com/ryanoasis/nerd-fonts/releases/download/v3.5.1/Meslo.tar.xz"
$nfDest = Join-Path $downloadsDir "Meslo.tar.xz"
$nfHash = "6b6624632dc6873dfb7681c3f818e7c01ab601ab707690b6440933bbe57e2b11"
Descargar-Verificar -Url $nfUrl -Destino $nfDest -HashEsperado $nfHash -Nombre "Meslo Nerd Font"

# 5. Nerd Fonts SHA-256
$nfShaUrl = "https://github.com/ryanoasis/nerd-fonts/releases/download/v3.5.1/SHA-256.txt"
$nfShaDest = Join-Path $downloadsDir "nerd-SHA-256.txt"
Invoke-WebRequest -Uri $nfShaUrl -OutFile $nfShaDest -UseBasicParsing

Write-Host "=== Todos los archivos descargados ===" -ForegroundColor Green
Write-Host "Ahora ejecuta: .\scripts\configurar-perfiles.ps1" -ForegroundColor Cyan
