# Grub Designer v0.1.5

Patch release of **Grub Designer** fixing startup resolution preferences and adding variable interpolation for custom internal font names in the PF2 Font Converter.

## What's Fixed

- **Default Resolution Preference on Startup & New Projects (#4):** Grub Designer now honors `Preferences > Canvas > New Projects > Default Resolution` on startup (including `1280x720 HD`, `3840x2160 4K`, and `1024x768 XGA`) and sets a matching default project name (`Untitled_Theme_720p`, `Untitled_Theme_4K`, `Untitled_Theme_XGA`, or `Untitled_Theme_1080p`). Added `3840x2160 4K` to the canvas viewport presets and fixed the New Project modal default naming.
- **PF2 Converter Internal Font Name Variables (#5):** The `Internal Font Name` override field in the PF2 Font Converter's Advanced tab now supports `{family}`, `{style}`, and `{size}` variable interpolation (preserving original letter casing) for both the live Output Queue preview and the encoded `.pf2` `NAME` section, allowing unique GRUB font names across multi-size batches (e.g., `Sans Reg {size}` → `Sans Reg 16`, `Sans Reg 24`).

---

## Downloads & Installation

### Linux

- **AppImage (universal):** `Grub Designer-0.1.5.AppImage`
  ```bash
  chmod +x "Grub Designer-0.1.5.AppImage"
  ./"Grub Designer-0.1.5.AppImage"
  ```
- **Debian / Ubuntu (`.deb`):** `grub-designer_0.1.5_amd64.deb`
  ```bash
  sudo apt install ./grub-designer_0.1.5_amd64.deb
  grub-designer
  ```

### Windows

- **Installer (NSIS):** `Grub Designer Setup 0.1.5.exe` — Standard installer with Start Menu shortcut and uninstaller.
- **Portable:** `Grub Designer 0.1.5.exe` — Standalone executable, no installation required.

> **Windows SmartScreen Note:** Because this release is not signed with a paid EV code-signing certificate, Windows SmartScreen may display a warning on first launch. Click **More info → Run anyway** after verifying the SHA-256 checksum below.

### macOS

- **Archive (`.zip`):** `Grub Designer-0.1.5-mac.zip` — Extract and move `Grub Designer.app` to `/Applications`.

> **macOS Gatekeeper Note:** Because this build is not Apple-notarized yet, right-click `Grub Designer.app` and choose **Open**, or run:
> ```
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
Get-FileHash "Grub Designer Setup 0.1.5.exe" -Algorithm SHA256
```

---

*GNU GRUB is a project and trademark of the Free Software Foundation (FSF). Grub Designer is not affiliated with FSF.*
