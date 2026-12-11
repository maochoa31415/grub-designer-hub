# Grub Designer v0.1.2

Patch release of **Grub Designer** fixing Linux AppImage startup failures on Wayland sessions and virtual machines without 3D hardware acceleration.

## What's Fixed

- **Linux AppImage & Terminal Launcher X11/XWayland Fallback:** Updated the Linux launcher wrapper (`after-pack.mjs`) to pass `--ozone-platform=x11` before Electron initializes whenever `$DISPLAY` is available and the user has not explicitly passed `--ozone-platform` or `--ozone-platform-hint`. This resolves `wayland_zwp_linux_dmabuf` / `drmGetDeviceFromDevId` startup errors on Wayland desktops and VMs (e.g. VMware/VirtualBox without 3D acceleration) while keeping pure Wayland sessions (without XWayland) working cleanly.
- **Window Visibility Fallback on Software Compositors:** Added a `did-finish-load` fallback timer in the Electron main window so the window cannot remain stuck hidden if a software or VM compositor delays or omits the `ready-to-show` event.

---

## Downloads & Installation

### Linux

- **AppImage (universal):** `Grub Designer-0.1.2.AppImage`
  ```bash
  chmod +x "Grub Designer-0.1.2.AppImage"
  ./"Grub Designer-0.1.2.AppImage"
  ```
- **Debian / Ubuntu (`.deb`):** `grub-designer_0.1.2_amd64.deb`
  ```bash
  sudo apt install ./grub-designer_0.1.2_amd64.deb
  grub-designer
  ```

### Windows

- **Installer (NSIS):** `Grub Designer Setup 0.1.2.exe` — Standard installer with Start Menu shortcut and uninstaller.
- **Portable:** `Grub Designer 0.1.2.exe` — Standalone executable, no installation required.

> **Windows SmartScreen Note:** Because this release is not signed with a paid EV code-signing certificate, Windows SmartScreen may display a warning on first launch. Click **More info → Run anyway** after verifying the SHA-256 checksum below.

### macOS

- **Archive (`.zip`):** `Grub Designer-0.1.2-mac.zip` — Extract and move `Grub Designer.app` to `/Applications`.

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
Get-FileHash "Grub Designer Setup 0.1.2.exe" -Algorithm SHA256
```

---

*GNU GRUB is a project and trademark of the Free Software Foundation (FSF). Grub Designer is not affiliated with FSF.*
