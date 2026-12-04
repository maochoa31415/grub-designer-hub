# Changelog

All notable changes to **Grub Designer** are documented in this file.

The format is based on [Keep a Changelog](https://keepachangelog.com/en/1.1.0/),
and this project adheres to [Semantic Versioning](https://semver.org/spec/v2.0.0.html).

## [0.1.1] - 2026-12-04

### Fixed
- **Progress Bar Text Suppression (`show_text = false`):** Omitted `text` and non-standard `show_text` during `theme.txt` compilation when countdown text is disabled so real GRUB 2 (`gui_progress_bar.c`) does not render text over the bar.
- **Slim Progress Bar Geometry (`height < 28` / `width < 200`):** Wrapped slim `progress_bar` widgets in an origin-anchored `+ canvas` clip container so GRUB 2's hardcoded `200×28` minimum size no longer inflates thin bars while preserving live countdown redraw bounds.
- **Label Whitespace Fidelity (`+ hbox` / `+ vbox`):** Preserved leading, trailing, and consecutive spaces in `text` properties when serializing `theme.txt` and rendered canvas labels with `whitespace-pre`.
- **Terminal Emulator 9-Slice Rendering:** Removed the extra outer rectangular CSS drop shadow when a 9-slice `terminal-box` is loaded so only the theme's native border slices render.
- **Terminal Emulator Viewport Background:** Filled the inner `gfxterm` terminal viewport with solid black (`#000000`) inside the 9-slice padding to match real GRUB 2 output.
- **Terminal Emulator Cursor:** Changed the terminal cursor from a solid block to a blinking underscore (`_`) matching real GRUB 2 prompts.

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
