# Grub Designer v0.1.1

Patch release of **Grub Designer** improving 1:1 visual fidelity between the studio canvas/emulator and real GNU GRUB 2 (`gfxmenu` / `gfxterm`).

## What's Fixed

- **Textless `progress_bar` Export (`show_text = false`):** Omitted `text` (and the non-standard `show_text` key) when `show_text` is disabled so real GRUB 2 (`gui_progress_bar.c`) leaves `template` unset instead of rendering countdown text over the bar.
- **Slim `progress_bar` Height & Width Fidelity (`< 28px` / `< 200px`):** Automatically wrapped slim `progress_bar` widgets inside an origin-anchored `+ canvas` clip container so GRUB 2's hardcoded `200×28` minimum size in `progress_bar_get_minimal_size()` no longer inflates thin bars, while preserving screen-space coordinates for live countdown redraws and round-trip `theme.txt` imports.
- **Literal Whitespace Preservation in Labels (`+ hbox` / `+ vbox`):** Preserved leading, trailing, and consecutive spaces in `text` properties during `theme.txt` compilation and switched canvas renderers to `whitespace-pre` to match `grub_font_draw_string()`.
- **9-Slice Terminal Box Rendering:** Removed the extra outer rectangular CSS drop shadow (`shadow-2xl`) around loaded 9-slice `terminal-box` frames so only the theme's native PNG border assets are rendered.
- **Solid Black Terminal Viewport:** Rendered the inner `gfxterm` viewport (`cmdline`, script `editor`, and canvas preview) with a solid `#000000` background inside the 9-slice padding, matching real GRUB 2 behavior.
- **Underscore Terminal Cursor:** Replaced the solid block cursor with a blinking underscore (`_`) cursor matching real GRUB 2 terminal prompts.

---

## Downloads & Installation

### Linux

- **AppImage (universal):** `Grub Designer-0.1.1.AppImage`
  ```bash
  chmod +x "Grub Designer-0.1.1.AppImage"
  ./"Grub Designer-0.1.1.AppImage"
  ```
- **Debian / Ubuntu (`.deb`):** `grub-designer_0.1.1_amd64.deb`
  ```bash
  sudo apt install ./grub-designer_0.1.1_amd64.deb
  grub-designer
  ```

### Windows

- **Installer (NSIS):** `Grub Designer Setup 0.1.1.exe` — Standard installer with Start Menu shortcut and uninstaller.
- **Portable:** `Grub Designer 0.1.1.exe` — Standalone executable, no installation required.

> **Windows SmartScreen Note:** Because this release is not signed with a paid EV code-signing certificate, Windows SmartScreen may display a warning on first launch. Click **More info → Run anyway** after verifying the SHA-256 checksum below.

### macOS

- **Archive (`.zip`):** `Grub Designer-0.1.1-mac.zip` — Extract and move `Grub Designer.app` to `/Applications`.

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
Get-FileHash "Grub Designer Setup 0.1.1.exe" -Algorithm SHA256
```

---

*GNU GRUB is a project and trademark of the Free Software Foundation (FSF). Grub Designer is not affiliated with FSF.*
