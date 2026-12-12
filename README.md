<div align="center">

<picture>
  <source media="(prefers-color-scheme: dark)" srcset="assets/logo-dark.png">
  <source media="(prefers-color-scheme: light)" srcset="assets/logo-light.png">
  <img alt="Grub Designer Logo" src="assets/logo-dark.png" width="96">
</picture>

# Grub Designer

**Free visual desktop studio for designing, emulating 1:1, and exporting GNU GRUB 2 bootloader themes.**

**English** · [Español](README.es.md) · [Português](README.pt.md)

[![Latest Release](https://img.shields.io/github/v/release/maochoa31415/grub-designer-hub?style=flat-square&label=Release&color=10b981)](https://github.com/maochoa31415/grub-designer-hub/releases/latest)
[![Platforms](https://img.shields.io/badge/Platforms-Linux%20%7C%20Windows%20%7C%20macOS-3b82f6?style=flat-square)](#download--installation)
[![License](https://img.shields.io/badge/License-Freeware-6366f1?style=flat-square)](LICENSE)
[![Website](https://img.shields.io/badge/Website-grubdesigner.dev-0f172a?style=flat-square)](https://grubdesigner.dev)
[![Buy Me a Coffee](https://img.shields.io/badge/Support-Buy%20Me%20a%20Coffee-ffdd00?style=flat-square&logo=buy-me-a-coffee&logoColor=000000)](https://www.buymeacoffee.com/maochoa3141)

</div>

---

<p align="center">
  <picture>
    <source media="(prefers-color-scheme: dark)" srcset="assets/demo-dark.gif">
    <source media="(prefers-color-scheme: light)" srcset="assets/demo-light.gif">
    <img alt="Grub Designer Demo" src="assets/demo-dark.gif" width="100%">
  </picture>
</p>

<details>
<summary><strong>View High-Resolution UI Previews (Dark &amp; Light)</strong></summary>

<br>

**Studio Dark Theme**
![Grub Designer Dark UI Preview](assets/preview-dark.png)

**Studio Light Theme**
![Grub Designer Light UI Preview](assets/preview-light.png)

</details>

---

## Key Features

- **Visual Interactive Canvas:** Place, resize, and align GRUB 2 widgets (`boot_menu`, `label`, `image`, `progress_bar`, `circular_progress`) with smart guides, zoom/pan navigation, layers management, and full Undo/Redo history.
- **1:1 GRUB 2 Boot Emulator:** Test boot menu navigation with your keyboard and simulate the boot countdown directly inside the app before installing on your system.
- **Live `theme.txt` Compiler:** Edit properties in a schema-driven inspector with real-time `theme.txt` output and component ID validation.
- **9-Slice Boxes & Asset Pipeline:** Build scalable 9-slice frames (`_nw` through `_se`) and export GRUB-compatible RGBA PNG assets cleanly.
- **Built-in `.pf2` Font Converter:** Convert standard `.ttf` / `.otf` fonts into GRUB 2 `.pf2` bitmap fonts locally with FreeType WASM.
- **One-Click Compiled ZIP Export:** Package `theme.txt`, fonts, and images ready to drop into `/boot/grub/themes/`.
- **100% Local & Private:** Runs completely offline with zero telemetry, adaptive Dark/Light UI themes, and English, Spanish, and Portuguese localization.

---

## Download & Installation

Get the latest binaries from [**GitHub Releases (`v0.1.2`)**](https://github.com/maochoa31415/grub-designer-hub/releases/latest).

| Platform | Package | Architecture | Checksums |
| :--- | :--- | :--- | :--- |
| **Linux** | `Snap Store` / `Grub Designer-0.1.2.AppImage` / `grub-designer_0.1.2_amd64.deb` | `x86_64` | [SHA256SUMS.txt](releases/v0.1.2/SHA256SUMS.txt) |
| **Windows** | `Grub Designer Setup 0.1.2.exe` (Installer) / `Grub Designer 0.1.2.exe` (Portable) | `x64` | [SHA256SUMS.txt](releases/v0.1.2/SHA256SUMS.txt) |
| **macOS** | `Grub Designer-0.1.2-mac.zip` | `x64` | [SHA256SUMS.txt](releases/v0.1.2/SHA256SUMS.txt) |

### Linux

**Snap Store (Ubuntu / Snap-enabled distros):**

```bash
sudo snap install grub-designer
grub-designer
```

Also available on the [Snap Store](https://snapcraft.io/grub-designer). To uninstall: `sudo snap remove grub-designer`.

**AppImage (Universal):**

```bash
chmod +x "Grub Designer-0.1.2.AppImage"
./"Grub Designer-0.1.2.AppImage"
```

**Debian / Ubuntu (`.deb`):**

```bash
sudo apt install ./grub-designer_0.1.2_amd64.deb
grub-designer
```

To uninstall the `.deb` package:

```bash
sudo apt remove --purge grub-designer
```

**NixOS (via Nix flake):**

This repository's [`dev-nix` branch](https://github.com/maochoa31415/grub-designer-hub/tree/dev-nix) ships a Nix flake that packages the AppImage as a Nix derivation (FHS sandbox), so it runs on NixOS. As the app is closed-source freeware, it is packaged rather than built from source.

```bash
git clone --branch dev-nix https://github.com/maochoa31415/grub-designer-hub.git
cd grub-designer-hub

# Build (unfree software must be allowed explicitly)
NIXPKGS_ALLOW_UNFREE=1 nix build .#grub-designer --impure

# Launch with the one-click script (auto-detects X11 / Wayland)
./nix-run-grub-designer.sh
```

If GitHub Releases is unreachable, point the flake at a locally verified AppImage with `GRUB_DESIGNER_APPIMAGE=/path/to/Grub.Designer-0.1.2.AppImage`. See [NIXOS.md](NIXOS.md) for full details (in Chinese), including local nixpkgs overrides and display-session notes.

### Windows

- **Installer:** Run `Grub Designer Setup 0.1.2.exe` to install with Start Menu shortcuts and uninstaller.
- **Portable:** Run `Grub Designer 0.1.2.exe` directly without installation.

> **Note:** Because this release is not signed with a paid EV certificate, Windows SmartScreen may show a warning on first launch. Verify the SHA-256 checksum, then choose **More info → Run anyway**.

### macOS

1. Extract `Grub Designer-0.1.2-mac.zip`.
2. Move `Grub Designer.app` to `/Applications`.

> **Note:** Because this build is not Apple-notarized yet, right-click `Grub Designer.app` and click **Open**, or run:
>
> ```bash
> xattr -cr "/Applications/Grub Designer.app"
> ```

### Verify Checksums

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

## Documentation & Community

- **Website & Documentation:** [grubdesigner.dev](https://grubdesigner.dev)
- **Report a Bug:** [Open a Bug Report](https://github.com/maochoa31415/grub-designer-hub/issues/new?template=bug_report.yml)
- **Request a Feature:** [Open a Feature Request](https://github.com/maochoa31415/grub-designer-hub/issues/new?template=feature_request.yml)
- **Changelog:** [CHANGELOG.md](CHANGELOG.md)
- **Security Policy:** [SECURITY.md](SECURITY.md)

---

## Support the Project

Grub Designer is **free to download and use**. If it saves you time or helps you craft your dream bootloader theme, consider supporting continued development:

<a href="https://www.buymeacoffee.com/maochoa3141">
  <img src="https://img.shields.io/badge/Buy%20Me%20a%20Coffee-Support%20Grub%20Designer-ffdd00?style=for-the-badge&logo=buy-me-a-coffee&logoColor=000000" alt="Buy Me a Coffee">
</a>

---

## License & Legal Disclaimer

Grub Designer is distributed as closed-source freeware under the terms of [LICENSE](LICENSE). All GRUB 2 themes and assets you design or export with Grub Designer belong **100% to you**.

> GNU GRUB is a project and trademark of the Free Software Foundation (FSF). Grub Designer is not affiliated with FSF.
