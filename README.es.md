<div align="center">

<picture>
  <source media="(prefers-color-scheme: dark)" srcset="assets/logo-dark.png">
  <source media="(prefers-color-scheme: light)" srcset="assets/logo-light.png">
  <img alt="Logo de Grub Designer" src="assets/logo-dark.png" width="96">
</picture>

# Grub Designer

**Estudio visual de escritorio gratuito para diseñar, emular 1:1 y exportar temas gráficos de GNU GRUB 2.**

[English](README.md) · **Español** · [Português](README.pt.md)

[![Última Release](https://img.shields.io/github/v/release/maochoa31415/grub-designer-hub?style=flat-square&label=Release&color=10b981)](https://github.com/maochoa31415/grub-designer-hub/releases/latest)
[![Plataformas](https://img.shields.io/badge/Plataformas-Linux%20%7C%20Windows%20%7C%20macOS-3b82f6?style=flat-square)](#descarga-e-instalación)
[![Licencia](https://img.shields.io/badge/Licencia-Freeware-6366f1?style=flat-square)](LICENSE)
[![Sitio Web](https://img.shields.io/badge/Web-grubdesigner.dev-0f172a?style=flat-square)](https://grubdesigner.dev/es)
[![Buy Me a Coffee](https://img.shields.io/badge/Apoyar-Buy%20Me%20a%20Coffee-ffdd00?style=flat-square&logo=buy-me-a-coffee&logoColor=000000)](https://www.buymeacoffee.com/maochoa3141)

</div>

---

<p align="center">
  <picture>
    <source media="(prefers-color-scheme: dark)" srcset="assets/demo-dark.gif">
    <source media="(prefers-color-scheme: light)" srcset="assets/demo-light.gif">
    <img alt="Demo de Grub Designer" src="assets/demo-dark.gif" width="100%">
  </picture>
</p>

<details>
<summary><strong>Ver capturas de la interfaz en alta resolución (Oscuro y Claro)</strong></summary>

<br>

**Tema Oscuro (Studio Dark)**
![Vista previa de Grub Designer en modo oscuro](assets/preview-dark.png)

**Tema Claro (Studio Light)**
![Vista previa de Grub Designer en modo claro](assets/preview-light.png)

</details>

---

## Características Principales

- **Lienzo Visual Interactivo:** Crea, redimensiona y alinea widgets de GRUB 2 (`boot_menu`, `label`, `image`, `progress_bar`, `circular_progress`) con guías inteligentes, zoom/pan, gestión de capas e historial completo de Deshacer/Rehacer.
- **Emulador 1:1 de GRUB 2:** Navega el menú de arranque con tu teclado y simula la cuenta regresiva directamente dentro de la app antes de tocar tu sistema.
- **Compilador de `theme.txt` en Vivo:** Edita propiedades en un inspector dinámico con salida de `theme.txt` en tiempo real y validación de IDs de componentes.
- **Cajas 9-Slice y Recursos Gráficos:** Diseña marcos 9-slice escalables (`_nw` hasta `_se`) y exporta PNG RGBA compatibles con GRUB 2.
- **Conversor Integrado de Fuentes `.pf2`:** Convierte fuentes `.ttf` / `.otf` a fuentes bitmap `.pf2` de GRUB 2 de forma local mediante FreeType WASM.
- **Exportación en ZIP Lista para Instalar:** Empaqueta `theme.txt`, fuentes e imágenes en un clic para copiar directamente en `/boot/grub/themes/`.
- **100% Local y Privado:** Funciona completamente sin conexión, sin telemetría, con temas Claro/Oscuro e interfaz en Español, Inglés y Portugués.

---

## Descarga e Instalación

Descarga los binarios oficiales desde [**GitHub Releases (`v0.1.4`)**](https://github.com/maochoa31415/grub-designer-hub/releases/latest).

| Plataforma | Paquete | Arquitectura | Checksums |
| :--- | :--- | :--- | :--- |
| **Linux** | `Snap Store` / `Grub Designer-0.1.4.AppImage` / `grub-designer_0.1.4_amd64.deb` | `x86_64` | [SHA256SUMS.txt](releases/v0.1.4/SHA256SUMS.txt) |
| **Windows** | `Grub Designer Setup 0.1.4.exe` (Instalador) / `Grub Designer 0.1.4.exe` (Portable) | `x64` | [SHA256SUMS.txt](releases/v0.1.4/SHA256SUMS.txt) |
| **macOS** | `Grub Designer-0.1.4-mac.zip` | `x64` | [SHA256SUMS.txt](releases/v0.1.4/SHA256SUMS.txt) |

### Linux

**Snap Store (Ubuntu / distros con Snap):**
```bash
sudo snap install grub-designer
grub-designer
```

También disponible en la [Snap Store](https://snapcraft.io/grub-designer). Para desinstalar: `sudo snap remove grub-designer`.

**AppImage (Universal):**
```bash
chmod +x "Grub Designer-0.1.4.AppImage"
./"Grub Designer-0.1.4.AppImage"
```

**Debian / Ubuntu (`.deb`):**
```bash
sudo apt install ./grub-designer_0.1.4_amd64.deb
grub-designer
```

Para desinstalar el paquete `.deb`:
```bash
sudo apt remove --purge grub-designer
```

### Windows

- **Instalador:** Ejecuta `Grub Designer Setup 0.1.4.exe` para instalar con accesos directos y desinstalador.
- **Portable:** Ejecuta `Grub Designer 0.1.4.exe` directamente sin instalación.

> **Nota:** Al no contar todavía con un certificado EV comercial, Windows SmartScreen puede mostrar una advertencia la primera vez. Verifica el checksum SHA-256 y haz clic en **Más información → Ejecutar de todas formas**.

### macOS

1. Descomprime `Grub Designer-0.1.4-mac.zip`.
2. Mueve `Grub Designer.app` a `/Applications`.

> **Nota:** Al no estar notarizada por Apple todavía, haz clic derecho en `Grub Designer.app` y selecciona **Abrir**, o ejecuta:
> ```bash
> xattr -cr "/Applications/Grub Designer.app"
> ```

### Verificar Checksums

```bash
# Linux
sha256sum -c SHA256SUMS.txt --ignore-missing

# macOS
shasum -a 256 -c SHA256SUMS.txt --ignore-missing
```

```powershell
# Windows (PowerShell)
Get-FileHash "Grub Designer Setup 0.1.4.exe" -Algorithm SHA256
```

---

## Documentación y Comunidad

- **Sitio Web y Documentación:** [grubdesigner.dev/es](https://grubdesigner.dev/es)
- **Reportar un Bug:** [Abrir reporte de bug](https://github.com/maochoa31415/grub-designer-hub/issues/new?template=bug_report.yml)
- **Sugerir una Funcionalidad:** [Abrir solicitud de funcionalidad](https://github.com/maochoa31415/grub-designer-hub/issues/new?template=feature_request.yml)
- **Historial de Cambios:** [CHANGELOG.md](CHANGELOG.md)
- **Política de Seguridad:** [SECURITY.md](SECURITY.md)

---

## Apoya el Proyecto

Grub Designer es **gratuito para descargar y usar**. Si te ahorra tiempo o te ayuda a crear el tema de arranque que imaginabas, puedes apoyar su desarrollo continuo:

<a href="https://www.buymeacoffee.com/maochoa3141">
  <img src="https://img.shields.io/badge/Buy%20Me%20a%20Coffee-Apoyar%20Grub%20Designer-ffdd00?style=for-the-badge&logo=buy-me-a-coffee&logoColor=000000" alt="Buy Me a Coffee">
</a>

---

## Licencia y Aviso Legal

Grub Designer se distribuye como software gratuito de código cerrado bajo los términos de [LICENSE](LICENSE). Todos los temas y recursos de GRUB 2 que diseñes o exportes con Grub Designer son **100% de tu propiedad**.

> GNU GRUB is a project and trademark of the Free Software Foundation (FSF). Grub Designer is not affiliated with FSF.
