# Orca Midnight para la terminal

Tema de terminal en formato Ghostty con los colores de **Orca Midnight**, el tema oscuro de la app [Orca](https://github.com/stablyai). El plugin original no trae colores para la terminal; este tema los arma con los de su editor para que la terminal combine con el resto de la ventana.

## Colores

| Uso | Color |
|---|---|
| Fondo (superficie del editor) | `#0c0e12` |
| Texto y cursor | `#e8eaf0` |
| Selección | `#343a47` |
| Rojo | `#ff7b7b` |
| Verde | `#a6d9a0` |
| Amarillo | `#f0c27b` |
| Azul | `#86b6ff` |
| Violeta | `#b9a7f8` |
| Cian | `#76d2d0` |
| Gris tenue | `#7f879a` |

Las variantes brillantes (8–15) son esos mismos colores aclarados un 18 % hacia el blanco.

## Archivos

- `themes/orca-midnight`: el tema (fondo, texto, cursor, selección y paleta de 16 colores).
- `config`: configuración de Ghostty que usa el tema, con fuente Cascadia Mono 14, márgenes de 12 × 10 px y divisores `#343a47`.
- `powershell/orca-kitty-images.ps1`: fragmento para el perfil de PowerShell que hace que la mascota de Hermes se vea nítida en Orca (ver abajo).

## Instalación en Orca (Windows)

1. Copia `config` a `%LOCALAPPDATA%\ghostty\config` y `themes/orca-midnight` a `%LOCALAPPDATA%\ghostty\themes\orca-midnight`.
2. En Orca: **Ajustes → Terminal → Importar desde Ghostty → Aplicar cambios**.

En macOS y Linux las rutas son `~/.config/ghostty/config` y `~/.config/ghostty/themes/`. También funciona directo en Ghostty.

## Mascota de Hermes nítida en Orca

En la terminal de Orca, la mascota de [Hermes Agent](https://hermes-agent.nousresearch.com) sale pixelada: Hermes la dibuja con medios bloques de colores (`▀▄`) en vez de como imagen.

**Por qué:** Hermes decide si puede mandar imágenes mirando las variables de la terminal. Orca se anuncia como `TERM_PROGRAM=Orca`, que Hermes no conoce, así que usa el modo de respaldo. Pero la terminal de Orca sí dibuja imágenes con el protocolo de gráficos de kitty, incluidos los *placeholders* Unicode que usa Hermes.

**Arreglo:** definir `KITTY_WINDOW_ID` solo cuando la terminal es de Orca. Con esa variable Hermes usa el modo imagen; en Windows Terminal y otras terminales no cambia nada.

El fragmento está en [`powershell/orca-kitty-images.ps1`](powershell/orca-kitty-images.ps1). Para agregarlo a tu perfil, desde la carpeta del repo:

```powershell
Add-Content -Path $PROFILE -Value (Get-Content .\powershell\orca-kitty-images.ps1 -Raw)
```

Hazlo en PowerShell 7 (`pwsh`) y también en Windows PowerShell 5.1 si usas los dos: cada uno tiene su propio `$PROFILE`. Después abre una terminal nueva en Orca y lanza `hermes`.

Para comprobarlo: `$env:KITTY_WINDOW_ID` debe valer `1` dentro de Orca y estar vacío fuera.

## Créditos

Colores tomados de [Orca Midnight](https://github.com/stablyai/orca-plugins/tree/main/plugins/midnight-theme) © 2026 Lovecast Inc., con licencia MIT.

## Licencia

[MIT](LICENSE) © 2026 Miguel Alonso Vivar Farfán
