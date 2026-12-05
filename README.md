# Terminal Modernization - Windows 10

Modernización completa de la terminal de Windows 10 para conseguir una experiencia similar o superior a Windows Terminal de Windows 11, **sin actualizar a Windows 11**, **sin Microsoft Store**, **sin winget**, **sin Chocolatey** y **sin Scoop**.

Todo se instala desde instaladores oficiales (MSI, EXE, ZIP portable) descargados directamente de los repositorios oficiales de sus desarrolladores.

---

## ✅ Qué se instala

| Componente | Versión | Origen oficial |
|---|---|---|
| Windows Terminal (portable/ZIP) | 1.25.3131.0 | https://github.com/microsoft/terminal |
| Oh My Posh | 33.4.2 | https://github.com/JanDeDobbeleer/oh-my-posh |
| MesloLGM Nerd Font | 3.5.1 | https://github.com/ryanoasis/nerd-fonts |
| Terminal-Icons | 0.11.0 | https://github.com/devblackops/Terminal-Icons |
| posh-git | 1.1.0 | https://github.com/dahlbyk/posh-git |
| PowerShell 7 | 7.5.4 (ya existente) | https://github.com/PowerShell/PowerShell |
| PowerShell 5.1 | 5.1 (sistema, intacto) | Microsoft |
| CMD | 10.0.19045.6466 (sistema, intacto) | Microsoft |

---

## 📋 Requisitos previos (verificados en el equipo)

- **Sistema operativo:** Windows 10 Pro 22H2 (build 19045.6466, x64)
- **PowerShell 7:** 7.5.4 ya instalado (firma Microsoft verificada)
- **Windows Terminal:** NO estaba instalado
- **Conectividad:** GitHub accesible mediante IPs verificadas (DNS local envenenado, se usó `--resolve` con IPs de 8.8.8.8)

---

## 📂 Estructura del repositorio

```
TerminalModernization-GitHubRepo/
├── README.md                      # Esta guía
├── INSTALAR.md                    # Pasos detallados de instalación
├── REVERSION.md                   # Cómo revertir todos los cambios
├── VERSIONS.md                    # Versiones instaladas y URLs oficiales
├── LICENSE                        # MIT
├── .gitignore
├── configs/                       # Archivos de configuración listos para copiar
│   ├── settings.json              # Windows Terminal (portable)
│   ├── Microsoft.PowerShell_profile.ps1   # Perfil PowerShell 7
│   ├── Microsoft.PowerShell_profile_ps51.ps1  # Perfil Windows PowerShell 5.1
│   └── modern-clean.omp.json      # Tema Oh My Posh limpio y profesional
├── scripts/                       # Scripts de automatización
│   ├── instalar-terminal.ps1      # Descarga e instala todo
│   └── configurar-perfiles.ps1    # Aplica perfiles y configuración
└── backups-info/                  # Documentación de ubicación de backups
    └── ubicacion-backups.md
```

---

## 🚀 Instalación rápida

Desde PowerShell 7 como usuario normal (no se requiere reinicio):

```powershell
# 1. Clonar este repositorio
git clone https://github.com/Chichimokers/TerminalModernization-GitHubRepo.git
cd TerminalModernization-GitHubRepo

# 2. Ejecutar el script de instalación
.\scripts\instalar-terminal.ps1

# 3. Aplicar configuraciones
.\scripts\configurar-perfiles.ps1
```

> **Importante:** Antes de ejecutar cada instalador, el script verifica que proviene de una fuente oficial, comprueba firma digital y SHA256 cuando el proyecto publique hashes.

---

## 🔧 Configuración manual paso a paso

### 1. Windows Terminal (portable)

Descargar:  
https://github.com/microsoft/terminal/releases/download/v1.25.3131.0/Microsoft.WindowsTerminal_1.25.3131.0_x64.zip

Extraer en: `%LOCALAPPDATA%\Programs\Windows Terminal`

Crear archivo vacío `.portable` junto a `WindowsTerminal.exe` para modo portable.

Agregar `%LOCALAPPDATA%\Programs\Windows Terminal` al PATH de usuario.

### 2. Oh My Posh

Descargar:  
https://github.com/JanDeDobbeleer/oh-my-posh/releases/download/v33.4.2/posh-windows-amd64.exe

Instalar en: `%LOCALAPPDATA%\Programs\oh-my-posh\bin\oh-my-posh.exe`

Agregar `%LOCALAPPDATA%\Programs\oh-my-posh\bin` al PATH de usuario.

Copiar tema: `configs/modern-clean.omp.json` → `%LOCALAPPDATA%\Programs\oh-my-posh\themes\`

### 3. Fuente MesloLGM Nerd Font

Descargar:  
https://github.com/ryanoasis/nerd-fonts/releases/download/v3.5.1/Meslo.tar.xz

Extraer y registrar en `HKCU:\Software\Microsoft\Windows NT\CurrentVersion\Fonts`:
- MesloLGMNerdFont-Regular.ttf
- MesloLGMNerdFont-Bold.ttf
- MesloLGMNerdFont-Italic.ttf
- MesloLGMNerdFont-BoldItalic.ttf

### 4. Terminal-Icons y posh-git (PowerShell Gallery)

```powershell
Install-Module Terminal-Icons -Repository PSGallery -Scope CurrentUser -Force
Install-Module posh-git -Repository PSGallery -Scope CurrentUser -Force
```

### 5. Perfiles de PowerShell

Copiar:
- `configs/Microsoft.PowerShell_profile.ps1` → `$HOME\Documents\PowerShell\Microsoft.PowerShell_profile.ps1`
- `configs/Microsoft.PowerShell_profile_ps51.ps1` → `$HOME\Documents\WindowsPowerShell\Microsoft.PowerShell_profile.ps1`

---

## 🎨 Características configuradas

- **Pestañas múltiples** con perfiles: PowerShell 7 (predeterminado), Windows PowerShell, Command Prompt
- **Paneles divididos:** `Ctrl+Alt+Shift+1` (vertical), `Ctrl+Alt+Shift+2` (horizontal)
- **Transparencia:** 92 % con acrílico
- **Tema oscuro:** "Modern Dark" profesional
- **Fuente:** MesloLGM Nerd Font en todos los perfiles
- **Oh My Posh:** Prompt con usuario, ruta, rama Git, estado, tiempo de ejecución, versiones Node/Python/Go
- **Terminal-Icons:** Iconos para carpetas, .js, .ts, .py, .java, .c, .cpp, .json, .yaml, .md, .exe, .zip, .7z, etc.
- **PSReadLine:** Autocompletado predictivo (`Tab`), búsqueda de historial (`↑`/`↓`), syntax highlighting
- **CMD clásico:** Intacto, no reemplazado, disponible como perfil secundario

---

## 🔒 Seguridad

- Firma digital verificada en `WindowsTerminal.exe` (Microsoft Corporation)
- Firma digital verificada en `oh-my-posh.exe` (Jan Joris De Dobbeleer)
- SHA256 de Oh My Posh verificado contra `checksums.txt` oficial
- SHA256 de MesloLGM verificado contra `SHA-256.txt` oficial
- No se desactivó Windows Defender, UAC, SmartScreen ni mecanismos de seguridad
- No se modificaron políticas de seguridad
- No se desinstaló software existente sin autorización

---

## 🔙 Reversión completa

Consulta [`REVERSION.md`](REVERSION.md) para restaurar el estado original de tu sistema.

Todos los backups se guardan en:  
`C:\Users\erne\Documents\TerminalModernization-Backup\`

---

## ⚠️ Limitaciones conocidas

- Windows Terminal instalado en modo **portable/ZIP** no puede establecerse como **terminal predeterminada del sistema** (esa función requiere la versión MSIX empaquetada). Para abrir CMD con apariencia moderna, usa el perfil "Command Prompt" dentro de Windows Terminal.
- `cmd.exe` clásico sigue funcionando exactamente igual; no fue modificado ni reemplazado.
- La predicción de PSReadLine funciona en consolas reales (Windows Terminal, CMD), no en salidas redirigidas.

---

## 📞 Soporte

Si algo falla, revisa los logs en `C:\Users\erne\Documents\TerminalModernization-Backup\logs\` o abre un issue en este repositorio.
