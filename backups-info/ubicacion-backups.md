# Ubicación de los backups

Todos los backups realizados antes de modificar el sistema se encuentran en:

```
C:\Users\erne\Documents\TerminalModernization-Backup\
```

### Subcarpetas

| Carpeta | Contenido |
|---|---|
| `configs/` | Configuraciones originales: WT settings, perfiles PS, fuentes HKCU, PATH de usuario |
| `downloads/` | Instaladores descargados (WT ZIP, MSIX, OMP EXE, checksums, temas, Meslo.tar.xz, SHA-256.txt, Terminal-Icons nupkg) |
| `logs/` | Scripts y resultados de validación final |

### Archivos clave

| Archivo | Descripción |
|---|---|
| `env-original.txt` | Variables de entorno originales antes de cualquier cambio |
| `os-original.txt` | Información del sistema (versión, build, arquitectura) |
| `psmodules-original.txt` | Módulos de PowerShell instalados originalmente |
| `psprofile-dir-original.txt` | Contenido del directorio de perfiles PowerShell original |
| `psversion-original.txt` | Versión de PowerShell original |
| `wt-settings-original.json` | Configuración original de Windows Terminal (si existía) |
| `user-path-original.txt` | PATH de usuario original |

### Cómo usar los backups para revertir

Consulta [`REVERSION.md`](https://github.com/Chichimokers/TerminalModernization-GitHubRepo/blob/main/REVERSION.md) para el procedimiento completo de reversión.
