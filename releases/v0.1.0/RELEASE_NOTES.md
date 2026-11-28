# Grub Designer v0.1.0

Initial public desktop release of **Grub Designer** — a free, local, visual studio for designing, emulating 1:1, and exporting **GNU GRUB 2** bootloader themes.

## Highlights

- **Visual Interactive Canvas:** Create and arrange GRUB widgets with drag-and-drop placement, smart guides, alignment tools, layers, and full Undo/Redo history.
- **1:1 GRUB 2 Boot Emulator:** Test boot menu navigation with your keyboard and preview countdown progress bars before touching `/boot/grub`.
- **Live `theme.txt` Compiler:** Real-time schema-driven inspector with component ID validation and instant `theme.txt` output.
- **Built-in `.pf2` Font Converter:** Convert TTF/OTF fonts to GRUB `.pf2` bitmap fonts locally via FreeType WASM.
- **Ready-to-Install ZIP Export:** Export `theme.txt` and normalized RGBA PNG assets in one click.
- **Dark & Light Studio UI:** Available in English, Spanish, and Portuguese — 100% offline with zero telemetry.

---

## Downloads & Installation

### Linux

- **AppImage (universal):** `Grub Designer-0.1.0.AppImage`
  ```bash
  chmod +x "Grub Designer-0.1.0.AppImage"
  ./"Grub Designer-0.1.0.AppImage"
  ```
- **Debian / Ubuntu (`.deb`):** `grub-designer_0.1.0_amd64.deb`
  ```bash
  sudo apt install ./grub-designer_0.1.0_amd64.deb
  grub-designer
  ```

### Windows

- **Installer (NSIS):** `Grub Designer Setup 0.1.0.exe` — Standard installer with Start Menu shortcut and uninstaller.
- **Portable:** `Grub Designer 0.1.0.exe` — Standalone executable, no installation required.

> **Windows SmartScreen Note:** Because this release is not signed with a paid EV code-signing certificate, Windows SmartScreen may display a warning on first launch. Click **More info → Run anyway** after verifying the SHA-256 checksum below.

### macOS

- **Archive (`.zip`):** `Grub Designer-0.1.0-mac.zip` — Extract and move `Grub Designer.app` to `/Applications`.

> **macOS Gatekeeper Note:** Because this build is not Apple-notarized yet, right-click `Grub Designer.app` and choose **Open**, or run:
> ```bash
> xattr -cr "/Applications/Grub Designer.app"
> ```

---

## Integrity Verification (`SHA256SUMS.txt`)

Download `SHA256SUMS.txt` alongside your installer and verify:

```bash
# Linux
sha256sum -c SHA256SUMS.txt --ignore-missing

# macOS
shasum -a 256 -c SHA256SUMS.txt --ignore-missing
```

```powershell
# Windows (PowerShell)
Get-FileHash "Grub Designer Setup 0.1.0.exe" -Algorithm SHA256
```

---

*GNU GRUB is a project and trademark of the Free Software Foundation (FSF). Grub Designer is not affiliated with FSF.*
