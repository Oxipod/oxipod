# Technical Decisions Log — Oxipod

Chronological record of key project decisions. For major architectural decisions, see `docs/adr/`.

---

## 2026-12-06

### [D-001] Rename: `oxibay` -> `Oxipod`
- **Decision**: The project and GitHub organization are named **Oxipod** (`github.com/Oxipod`).
- **Note**: The local workspace directory currently remains `/home/ismael/Dev/oxibay` until the user decides to rename it.

### [D-002] Single Primary Language: Rust
- **Decision**: The entire ecosystem (core, boot, sys, WM, overlay, launcher, HTTP server, and installer) will be written in Rust to minimize RAM and CPU footprint on low-resource hardware.

### [D-003] Multi-Repository Architecture (8 Core Repositories)
- **Decision**: Split the project into `oxipod-core`, `oxipod-sys`, `oxipod-boot`, `oxipod-wm`, `oxipod-overlay`, `oxipod-launcher`, `oxipod-http`, and `oxipod-installer` (`docs/adr/0001-initial-architecture.md`).

### [D-004] X11 + Custom Window Manager (`oxipod-wm`)
- **Decision**: Build a custom Rust X11 Window Manager (`x11rb`) tailored for fullscreen gaming and top-most `oxipod-overlay` support.

### [D-005] Day-1 Hardware Targets: `x86_64` and `ARM64` SBCs
- **Decision**: Support both low-resource `x86_64` hardware and `ARM64` SBCs (Raspberry Pi, Orange Pi, etc.) from day 1 (`docs/adr/0002-technical-design-decisions.md`).

### [D-006] `gpui` UI + Cold-Hibernation for Launcher
- **Decision**: Use `gpui` (Vulkan/`blade-graphics` with `lavapipe` fallback) for both `oxipod-launcher` and `oxipod-overlay`. On game launch, `oxipod-launcher` persists minimal state and exits (0 MB RAM/VRAM) to be respawned when the game closes. `oxipod-overlay` creates its window/Vulkan context only when opened.

### [D-007] Dual-Mode Boot: Hotplug Stability & Agnostic Init
- **Decision**: Booting without a display enters Development Mode; plugging in a monitor later keeps Development Mode active so running Docker containers are never disrupted. Explicit mode switches happen via HTTP/overlay/CLI/reboot. Service management uses an init-agnostic `ServiceManager` trait (`systemd` MVP + `OpenRC` and `runit`).

### [D-008] Binary IPC Protocol with `postcard`
- **Decision**: Internal IPC uses Unix Domain Sockets with length-prefixed `postcard` binary serialization defined in `oxipod-core`.

### [D-009] Full SteamOS Quick Access Overlay from v1
- **Decision**: `oxipod-overlay` v1 includes exit game, volume, brightness, Wi-Fi, Bluetooth, power profiles, telemetry, and switch to Development Mode.

### [D-010] Modular Game Providers
- **Decision**: Declarative TOML profiles for any emulator (RetroArch + standalone), native Steam manifests, Epic Games via `legendary`, and local/GOG support later.

### [D-011] Optional HTTP Server (`oxipod-http`) in Both Modes
- **Decision**: When installed, `oxipod-http` runs in both Gaming and Development modes, serving REST + WebSocket + an embedded minimal Web UI with token/PIN authentication and LAN-only binding option.

### [D-012] Official License: `GPL-3.0-only`
- **Decision**: All repositories under `github.com/Oxipod` use `GPL-3.0-only`.

### [D-013] English-Only, Conventional Commits, and Linear Code Style
- **Decision**:
  - Everything in the project (code, comments, docs, ADRs, plans, memory, commit messages) MUST ALWAYS be in English.
  - All commits MUST use Conventional Commits (`feat:`, `fix:`, `chore:`, `docs:`, `refactor:`, `perf:`, `test:`, `build:`, `ci:`).
  - Code MUST use standard `rustfmt` formatting and favor clear, linear, self-contained flow over fragmented abstractions so readers never have to jump around files to understand it.

### [D-014] Brand Identity, Minimalist Logo & Unified Game Library UX
- **Decision**:
  - Strict dark-only visual identity (`#08080A` / `#101014` obsidian surfaces with restrained `#F97316` Rust-orange focus accents) and an ultra-minimal 2-shape capsule+dot logo (`docs/BRAND_IDENTITY.md`, `assets/brand/`).
  - **Unified Game Library**: Games from all sources (Steam, Epic, emulators, local) are presented together in one seamless library (`Home`, `Library`, `Collections`) — never siloed into separate storefront tabs.

### [D-015] Root Superproject + Git Submodules Layout
- **Decision**: The root workspace directory is itself a Git repository (`https://github.com/Oxipod/oxipod.git`), and every individual library/binary repository under `github.com/Oxipod/*` is mounted inside `repos/<name>` as a Git submodule.

### [D-016] Dormant `oxipod-overlayd` (`overlay.sock`) & `oxipod-session` Cold-Hibernation Split
- **Decision**:
  - `oxipod-overlay` ships a dormant IPC daemon (`oxipod-overlayd` listening on `overlay.sock`) that keeps zero `gpui`/Vulkan state (`0` MB VRAM) until `oxipod-wm` requests it to show, spawning and reaping the `oxipod-overlay` UI binary on demand.
  - `oxipod-launcher` ships a lightweight session supervisor (`oxipod-session` listening on `launcher.sock`) separate from the `oxipod-launcher` `gpui` binary so `oxipod-launcher` can exit completely (`0` MB RAM/VRAM) on game launch and be respawned cleanly when the game exits.

### [D-017] `gpui` 0.2.2 Lockfile Pinning & `libxkbcommon-x11` Linker Resolution
- **Decision**: Binary `gpui` repositories (`oxipod-overlay` and `oxipod-launcher`) commit their `Cargo.lock` pinning `libc 0.2.182` / `nix 0.31.2` / `tempfile 3.20.0` / `tokio 1.44.0` to maintain compatibility with `gpui 0.2.2`'s transitive `xattr 0.2.3` dependency, and include a minimal Linux `build.rs` fallback symlinking `libxkbcommon-x11.so.0` when the unversioned `-dev` symlink is absent.
