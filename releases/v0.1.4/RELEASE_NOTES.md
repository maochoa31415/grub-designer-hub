# Grub Designer v0.1.4

Patch release of **Grub Designer** fixing manual width resizing and preservation for `label` widgets.

## What's Fixed

- **Label Manual Width Resizing (`hasManualWidth`):** Fixed `NodeTransformService.sanitizeTransformPatch()` so enabling manual width on a `label` widget now allows resizing its width via canvas handles (`w`/`e`) and the inspector `W` input (clamped to the minimum text width), and restores the auto-computed width when manual width is disabled.
- **Preserve Manual Width on Property & ID Updates:** Updated `NodeTransformService.syncLabelDimensions()`, `UpdatePropertyCommand`, and `UpdateNodeIdCommand` so editing a label's text, font, or `id` preserves its configured manual width (only expanding if the new text/font exceeds it).

---

## Downloads & Installation

### Linux

- **AppImage (universal):** `Grub Designer-0.1.4.AppImage`
  ```bash
  chmod +x "Grub Designer-0.1.4.AppImage"
  ./"Grub Designer-0.1.4.AppImage"
  ```
- **Debian / Ubuntu (`.deb`):** `grub-designer_0.1.4_amd64.deb`
  ```bash
  sudo apt install ./grub-designer_0.1.4_amd64.deb
  grub-designer
  ```

### Windows

- **Installer (NSIS):** `Grub Designer Setup 0.1.4.exe` — Standard installer with Start Menu shortcut and uninstaller.
- **Portable:** `Grub Designer 0.1.4.exe` — Standalone executable, no installation required.

> **Windows SmartScreen Note:** Because this release is not signed with a paid EV code-signing certificate, Windows SmartScreen may display a warning on first launch. Click **More info → Run anyway** after verifying the SHA-256 checksum below.

### macOS

- **Archive (`.zip`):** `Grub Designer-0.1.4-mac.zip` — Extract and move `Grub Designer.app` to `/Applications`.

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
Get-FileHash "Grub Designer Setup 0.1.4.exe" -Algorithm SHA256
```

---

*GNU GRUB is a project and trademark of the Free Software Foundation (FSF). Grub Designer is not affiliated with FSF.*
