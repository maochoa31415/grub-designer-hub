# Changelog

All notable changes to **Grub Designer** are documented in this file.

The format is based on [Keep a Changelog](https://keepachangelog.com/en/1.1.0/),
and this project adheres to [Semantic Versioning](https://semver.org/spec/v2.0.0.html).

## [0.1.0] - 2026-11-28

### Added
- **Visual GRUB 2 Canvas Studio:** Drag-and-drop widget creation, smart alignment guides, zoom/pan navigation, layers management, and full Undo/Redo history.
- **1:1 GRUB 2 Boot Emulator:** Interactive preview modal with keyboard menu navigation and boot countdown simulation.
- **Live `theme.txt` Compiler & Inspector:** Schema-driven property inspector with real-time `theme.txt` generation and component ID validation.
- **9-Slice Styled Boxes & Image Assets:** Support for `desktop-image`, `+ image`, and 9-slice box frames (`_nw` through `_se`).
- **Built-in `.pf2` Font Converter:** Convert TTF/OTF fonts directly into GRUB 2 `.pf2` bitmap fonts locally via FreeType WASM.
- **Compiled Theme Export:** One-click export of ready-to-install ZIP packages (`theme.txt` + normalized assets).
- **Dual Studio UI Themes & Localization:** Native Dark and Light themes with English, Spanish, and Portuguese interface support.
- **Cross-Platform Desktop Releases:** Packaged installers and executables for Linux (`.AppImage`, `.deb`), Windows (NSIS Setup `.exe`, portable `.exe`), and macOS (`.zip`).
