# Perfil moderno para PowerShell 7 - Terminal Modernization
# Reversible: este archivo no existia antes de la instalacion.

$ErrorActionPreference = 'Continue'

$ompExe = Join-Path $env:LOCALAPPDATA 'Programs\oh-my-posh\bin\oh-my-posh.exe'
$ompTheme = Join-Path $env:LOCALAPPDATA 'Programs\oh-my-posh\themes\modern-clean.omp.json'

# Iconos de Terminal-Icons (distintos de los iconos de Oh My Posh)
if (Get-Module -ListAvailable -Name Terminal-Icons) {
    Import-Module Terminal-Icons -ErrorAction SilentlyContinue
    if (Get-Command Set-TerminalIconsIcon -ErrorAction SilentlyContinue) {
        foreach ($ext in @('.h', '.hpp', '.hxx')) {
            try { Set-TerminalIconsIcon -FileExtension $ext -Glyph 'nf-md-language_c' -Force -ErrorAction Stop } catch { }
        }
        foreach ($ext in @('.cc', '.cxx')) {
            try { Set-TerminalIconsIcon -FileExtension $ext -Glyph 'nf-md-language_cpp' -Force -ErrorAction Stop } catch { }
        }
    }
}

# posh-git: solo autocompletado de Git; el prompt lo dibuja Oh My Posh
if (Get-Module -ListAvailable -Name posh-git) {
    Import-Module posh-git -ErrorAction SilentlyContinue
    if ($GitPromptSettings) {
        $GitPromptSettings.EnablePromptStatus = $false
    }
}

# Oh My Posh
if (Test-Path $ompExe) {
    if (Test-Path $ompTheme) {
        (& $ompExe init pwsh --config $ompTheme) | Invoke-Expression
    }
    else {
        (& $ompExe init pwsh) | Invoke-Expression
    }
}

# PSReadLine: autocompletado predictivo, historial inteligente y resaltado
if (Get-Module -ListAvailable -Name PSReadLine) {
    Import-Module PSReadLine -ErrorAction SilentlyContinue
    $prlSteps = @(
        { Set-PSReadLineOption -EditMode Windows },
        { Set-PSReadLineOption -PredictionSource History },
        { Set-PSReadLineOption -PredictionViewStyle ListView },
        { Set-PSReadLineOption -HistorySearchCursorMovesToEnd },
        { Set-PSReadLineOption -ShowToolTips },
        { Set-PSReadLineOption -BellStyle None },
        { Set-PSReadLineOption -Colors @{
            Parameter              = '#E5C07B'
            Operator               = '#C678DD'
            Command                = '#61AFEF'
            Number                 = '#D19A66'
            String                 = '#98C379'
            Comment                = '#5C6370'
            Type                   = '#56B6C2'
            Variable               = '#E06C75'
            InlinePrediction       = '#5C6370'
            ListPrediction         = '#7F849C'
            ListPredictionSource   = '#56B6C2'
            ListPredictionSelected = '#3E4451'
            Selection              = '#3E4451'
        } },
        { Set-PSReadLineKeyHandler -Key UpArrow -Function HistorySearchBackward },
        { Set-PSReadLineKeyHandler -Key DownArrow -Function HistorySearchForward },
        { Set-PSReadLineKeyHandler -Key Tab -Function MenuComplete },
        { Set-PSReadLineOption -HistorySavePath (Join-Path $env:APPDATA 'Microsoft\Windows\PowerShell\PSReadLine\ConsoleHost_history.txt') }
    )
    foreach ($step in $prlSteps) {
        try { & $step }
        catch { Write-Verbose "PSReadLine: se omitio un ajuste: $($_.Exception.Message)" }
    }
}

# Atajos y funciones utiles (no sobrescriben cmdlets ni alias existentes)
function .. { Set-Location .. }
function ... { Set-Location ../.. }
function ll { Get-ChildItem -Force @args }
function gst { git status --short @args }
function gs { git status @args }
function gd { git diff @args }
function which { param([string]$Name) Get-Command $Name -ErrorAction SilentlyContinue | Select-Object -ExpandProperty Source }
