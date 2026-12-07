# ADR-0002: Technical Design Decisions (UI, IPC, Boot, License, and Code Style)

- **Status**: Accepted
- **Date**: 2026-12-06
- **Context**: Resolution of open Phase 0 design questions before initializing `oxipod-core` and subsequent repositories.

## Decisions

1. **Day-1 Hardware Targets: `x86_64` and `ARM64` SBCs**
   - Support both low-resource `x86_64` machines and `aarch64` SBCs (Raspberry Pi, Orange Pi, etc.) from day 1.
   - Avoid fragile C/C++ build dependencies wherever possible to keep cross-compilation straightforward.

2. **UI Framework: `gpui` for `oxipod-launcher` and `oxipod-overlay`**
   - Both graphical apps use `gpui` (Vulkan via `blade-graphics` on X11), relying on `lavapipe` (Mesa software Vulkan) as an automatic fallback on GPUs without hardware Vulkan.

3. **Launcher Idle Strategy: Cold-Hibernation**
   - When launching a game, `oxipod-launcher` saves its minimal navigation state and **exits completely** (0 MB RAM, 0 MB VRAM, 0% CPU).
   - The session supervisor respawns `oxipod-launcher` when the game exits and restores its state.
   - `oxipod-overlay` only opens its window and Vulkan context when triggered by the global shortcut.

4. **IPC Serialization: `postcard` over Unix Domain Sockets**
   - Internal IPC in `oxipod-core` uses compact binary `postcard` serialization with length-prefixed framing over Unix Domain Sockets.
   - `oxipod-http` translates `postcard` <-> JSON for HTTP/WebSocket clients.

5. **Dual-Mode Boot Hotplug & Init Systems (`oxipod-boot`)**
   - If the system boots headless into Development Mode and a display is connected later (hotplug), it **stays in Development Mode** to avoid killing running Docker containers or dev workloads. Mode changes happen explicitly via CLI, `oxipod-http`, `oxipod-overlay`, or reboot.
   - Service management is abstracted behind an init-agnostic `ServiceManager` trait (`systemd` adapter in MVP, with `OpenRC` and `runit` as secondary adapters).

6. **Feature Scope: Overlay, Game Providers, and HTTP Server**
   - `oxipod-overlay`: Full SteamOS Quick Access feature set from v1 (exit game, volume, brightness, Wi-Fi, Bluetooth, power profile, switch to Dev Mode).
   - `oxipod-launcher`: Declarative TOML profiles for any emulator (RetroArch + standalone), native Steam manifest parsing, Epic Games via `legendary`, and local/GOG support later.
   - `oxipod-http`: Runs in both Gaming and Dev modes when installed; exposes REST + WebSocket + embedded minimal Web UI, protected with token/PIN and LAN-only binding option.

7. **License: `GPL-3.0-only`**
   - All repositories under `github.com/Oxipod` are licensed under `GPL-3.0-only`.

8. **Language, Commits, and Code Readability Standard**
   - **English-only**: All code, comments, documentation, ADRs, plans, memory files, and commit messages are written strictly in English.
   - **Conventional Commits**: All commits follow `feat:`, `fix:`, `chore:`, `docs:`, `refactor:`, `perf:`, `test:`, `build:`, `ci:`.
   - **Linear, readable code**: Standard `rustfmt` formatting and straightforward, localized control flow — avoid unnecessary indirection or scattering small helpers across many files so readers do not have to jump around to understand the code.
