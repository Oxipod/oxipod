# Project Context — Oxipod

## Identity
- **Official Name**: Oxipod
- **Previous Name**: `oxibay` (still reflected in local path `/home/ismael/Dev/oxibay`)
- **GitHub Organization**: `https://github.com/Oxipod`
- **License**: `GPL-3.0-only`
- **Project Language**: **Strictly English** for all files, code, comments, documentation, memory, plans, and commits.

## Engineering & Style Conventions
- **Commits**: Conventional Commits (`feat:`, `fix:`, `chore:`, `docs:`, `refactor:`, `perf:`, `test:`, `build:`, `ci:`) in English.
- **Formatting**: Standard `cargo fmt` (`rustfmt`) everywhere.
- **Readability**: Prefer clear, linear, easy-to-follow code in one place. Avoid unnecessary indirection or scattering small helpers across multiple files.

## Hardware & OS Targets
- **Day-1 Target Hardware**: Low-resource `x86_64` machines (older mini PCs, recycled laptops, thin clients) **and** `ARM64` SBCs (`aarch64`: Raspberry Pi, Orange Pi, etc.).
- **UI Framework**: `gpui` (Vulkan/`blade-graphics` on X11, with `lavapipe` software Vulkan fallback when needed).
- **Operating System**: Any Linux distribution (distro-agnostic; `ServiceManager` trait with `systemd` MVP + `OpenRC`/`runit`).
- **Drivers**: Automatic detection and selection of the most resource-efficient drivers for the host machine (GPU, Wi-Fi, Bluetooth, Audio).

## Key Functional Requirements
1. **Gaming Integrations**: Declarative TOML emulator profiles (RetroArch, Dolphin, PCSX2, PPSSPP, DuckStation, etc.), Steam, Epic Games (`legendary`), and local/GOG games.
2. **Cold-Hibernation Idle Mode**: When launching a game, `oxipod-launcher` persists minimal state and exits (0 MB RAM/VRAM); the supervisor respawns it when the game finishes.
3. **SteamOS-Style Overlay**: Separate process and repository (`oxipod-overlay`), opened via global shortcut, providing game exit, volume, brightness, Wi-Fi, Bluetooth, power profiles, telemetry, and mode switching.
4. **Headless Development Mode**: Automatically activated when booting with no display connected; runs zero gaming/X11 processes and starts configured dev services (e.g., Docker) that remain stopped in Gaming Mode.
5. **Optional HTTP Control Server**: Independently installable `oxipod-http` daemon running in both modes with REST + WebSocket + embedded Web UI and token/PIN authentication.
