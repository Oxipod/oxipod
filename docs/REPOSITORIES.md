# Repository Catalog — `Oxipod` Organization

The root directory is the **`oxipod` superproject** (`https://github.com/Oxipod/oxipod`). Each library and binary below is its own independent Git repository under **`https://github.com/Oxipod`**, licensed under **`GPL-3.0-only`**, and mounted inside the root repository as a **Git submodule** at `repos/<repo-name>`.

---

## Dependency Graph

```mermaid
graph BT
    core["oxipod-core (lib)"]
    sys["oxipod-sys (lib + daemon)"]
    boot["oxipod-boot (bin)"]
    wm["oxipod-wm (bin)"]
    overlay["oxipod-overlay (bin)"]
    launcher["oxipod-launcher (bin)"]
    http["oxipod-http (bin)"]
    installer["oxipod-installer (bin)"]

    sys --> core
    boot --> core
    boot --> sys
    wm --> core
    overlay --> core
    overlay --> sys
    launcher --> core
    launcher --> sys
    http --> core
    installer --> core
    installer --> sys
```

---

## Repository Details

### 1. `oxipod-core`
- **Repository URL**: `https://github.com/Oxipod/oxipod-core`
- **Type**: Rust library crate (`lib`)
- **Responsibilities**:
  - Shared domain types (`GameEntry`, `ProviderKind`, `SystemMode`, `ServiceSpec`, `HardwareInfo`).
  - Length-prefixed **`postcard`** IPC protocol over Unix Domain Sockets.
  - TOML configuration schemas and loader (`/etc/oxipod/` and `~/.config/oxipod/`).
  - Shared error types and logging (`tracing`) helpers.
- **Internal dependencies**: None.

### 2. `oxipod-sys`
- **Repository URL**: `https://github.com/Oxipod/oxipod-sys`
- **Type**: Library + lightweight daemon (`oxipod-sysd`)
- **Responsibilities**:
  - Hardware inventory (`x86_64` and `ARM64` SBCs: GPU, CPU, RAM, Wi-Fi, Bluetooth, Audio, DRM displays).
  - Distro-agnostic Linux backend adapters:
    - Wi-Fi: `iwd` / `NetworkManager` / `wpa_supplicant`.
    - Bluetooth: `BlueZ` (via `zbus`).
    - Audio: `PipeWire` / `ALSA`.
    - Power: CPU governor, suspend, shutdown, reboot, backlight.
    - Input: gamepad discovery (`evdev`) and Guide/Home shortcut events.
  - Exposes controls and telemetry over `sys.sock`.
- **Internal dependencies**: `oxipod-core`.

### 3. `oxipod-boot`
- **Repository URL**: `https://github.com/Oxipod/oxipod-boot`
- **Type**: CLI binary + Boot/Mode orchestrator
- **Responsibilities**:
  - Detects connected displays at boot via DRM (`/sys/class/drm/*/status`).
  - Selects initial mode: **Gaming** (display connected) or **Development** (headless), respecting explicit overrides.
  - Preserves boot-time mode on monitor hotplug (never kills running Dev Mode services automatically).
  - Manages per-mode service profiles via an agnostic `ServiceManager` trait (`systemd` MVP + `OpenRC` and `runit` adapters).
  - Exposes explicit mode switching over `boot.sock` and CLI.
- **Internal dependencies**: `oxipod-core`, `oxipod-sys`.

### 4. `oxipod-wm`
- **Repository URL**: `https://github.com/Oxipod/oxipod-wm`
- **Type**: Binary (Custom X11 Window Manager)
- **Responsibilities**:
  - Ultra-lightweight X11 Window Manager in pure Rust (`x11rb`).
  - Borderless fullscreen management for games, emulators, and launcher.
  - Dedicated top-most layer and input focus handling for `oxipod-overlay`.
  - Global keyboard shortcut grabs (`GrabKey`) and overlay activation triggers.
  - Window/focus control over `wm.sock`.
- **Internal dependencies**: `oxipod-core`.

### 5. `oxipod-overlay`
- **Repository URL**: `https://github.com/Oxipod/oxipod-overlay`
- **Type**: Binary (Standalone `gpui` UI process)
- **Responsibilities**:
  - Separate process from `oxipod-launcher`, inspired by SteamOS Quick Access.
  - Stays dormant with no window/Vulkan context until triggered by the global shortcut.
  - Full v1 feature set: exit active game (clean `SIGTERM` with `SIGKILL` fallback), volume, brightness, Wi-Fi, Bluetooth, power profile, basic telemetry, and switch to Development Mode.
  - Communicates with `oxipod-wm`, `oxipod-sys`, and `oxipod-boot` via IPC.
- **Internal dependencies**: `oxipod-core`, `oxipod-sys`.

### 6. `oxipod-launcher`
- **Repository URL**: `https://github.com/Oxipod/oxipod-launcher`
- **Type**: Binary (`gpui` UI + Game Provider Engine)
- **Responsibilities**:
  - Controller-first `gpui` interface for `x86_64` and `ARM64` hardware.
  - Modular game provider system:
    - **Emulators**: declarative TOML profiles for any emulator (RetroArch + standalone emulators like Dolphin, PCSX2, PPSSPP, DuckStation).
    - **Steam**: native local Steam library manifest parsing (`libraryfolders.vdf` / `appmanifest_*.acf`).
    - **Epic Games**: lightweight integration via `legendary` CLI.
    - **Local / GOG**: native Linux games, scripts, and future GOG support.
  - **Cold-hibernation**: saves minimal UI state and exits completely while a game is running (0 MB RAM/VRAM); respawned by the session supervisor on exit.
- **Internal dependencies**: `oxipod-core`, `oxipod-sys`.

### 7. `oxipod-http`
- **Repository URL**: `https://github.com/Oxipod/oxipod-http`
- **Type**: Binary (Optional daemon)
- **Responsibilities**:
  - Optional HTTP/REST + WebSocket server running in both Gaming and Development modes when installed.
  - Includes a minimal Web UI embedded directly in the Rust binary.
  - Remote control for mode switching, dev services (Docker), game launch/stop, telemetry, and power actions.
  - Protected with token/PIN authentication and LAN-only binding option.
- **Internal dependencies**: `oxipod-core`.

### 8. `oxipod-installer`
- **Repository URL**: `https://github.com/Oxipod/oxipod-installer`
- **Type**: Binary (CLI / TUI)
- **Responsibilities**:
  - Distro-agnostic installer for Linux (`pacman`, `apt`, `dnf`, `apk`, `zypper`).
  - Inspects host hardware via `oxipod-sys` and installs/configures the best available drivers (GPU/Mesa/Vulkan/lavapipe, Wi-Fi, Bluetooth, Audio).
  - Installs selected Oxipod modules (including optional `oxipod-http`) and configures dual-mode boot services (`systemd` / `OpenRC` / `runit`).
- **Internal dependencies**: `oxipod-core`, `oxipod-sys`.
