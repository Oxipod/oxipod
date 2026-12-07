# Oxipod Technical Architecture

This document defines the overall architecture of the **Oxipod** ecosystem, its processes, inter-process communication, dual-mode boot lifecycle, and low-resource strategy.

---

## 1. High-Level Diagram

```mermaid
flowchart TD
    Boot["oxipod-boot (DRM Display Detection)"]
    Boot -->|"Display connected"| GamingMode["Gaming Mode"]
    Boot -->|"No display (Headless) / Dev Flag"| DevMode["Development Mode"]

    subgraph GamingStack["Gaming Mode Stack (Dev services stopped)"]
        X11["Minimal X11 Server"]
        WM["oxipod-wm (Custom X11 WM)"]
        Launcher["oxipod-launcher (gpui / Cold-hibernated while playing)"]
        Overlay["oxipod-overlay (Standalone gpui process, global shortcut)"]
        Game["Game / Emulator / Steam / Epic"]

        X11 --> WM
        WM --> Launcher
        WM --> Overlay
        WM --> Game
    end

    subgraph DevStack["Development Mode Stack (No X11 / Gaming)"]
        Docker["dockerd (and other configured dev services)"]
        SSH["sshd / dev tooling"]
    end

    subgraph CoreServices["Shared Base Services"]
        Sys["oxipod-sys (Hardware, Drivers, Audio, Network, BT)"]
        IPC["Local IPC (Unix Domain Sockets + postcard - oxipod-core)"]
        HTTP["oxipod-http (Optional - Runs in both modes)"]
    end

    GamingMode --> GamingStack
    DevMode --> DevStack
    GamingStack <--> IPC
    DevStack <--> IPC
    Sys <--> IPC
    HTTP <--> IPC
```

---

## 2. Dual-Mode Boot: Gaming Mode vs. Development Mode

### Automatic Boot Detection (`oxipod-boot`)
1. Early in userspace (before starting X11 or heavy services), `oxipod-boot` checks:
   - **Explicit override**: kernel parameter (`oxipod.mode=dev|gaming`), temporary state flag (from `oxipod-http`, `oxipod-overlay`, or CLI), or `/etc/oxipod/boot.toml`.
   - **Display detection (DRM/KMS)**: inspects `/sys/class/drm/card*-*/status` for any `connected` connector (with a brief configurable settle window, e.g. 1–2s for slow HDMI EDID).
2. **Display connected -> Gaming Mode**:
   - Keeps all services listed in `dev_services` (e.g., `docker`, `containerd`) **stopped**.
   - Starts the minimal gaming stack: `oxipod-sys`, X11 server, `oxipod-wm`, `oxipod-overlay` (dormant), and `oxipod-launcher`.
3. **No display connected -> Development Mode**:
   - **Does not start** X11, `oxipod-wm`, `oxipod-launcher`, or `oxipod-overlay`.
   - Starts services declared in `dev_services` (e.g., `docker`, `sshd`) via a distro-agnostic `ServiceManager` trait (`systemd` MVP + `OpenRC` and `runit` adapters).

### Mode Switching and Hotplug Behavior
- **No automatic switch on monitor hotplug**: If the system booted headless into Development Mode (e.g., running Docker containers) and a monitor is plugged in later, it **stays in Development Mode** so active workloads are never killed unexpectedly.
- **Explicit mode switching**: Via `oxipod-http`, `oxipod-overlay`, or CLI (`oxipod-boot switch dev|gaming`), the system cleanly stops the active stack and brings up the target mode without requiring a reboot.

---

## 3. Gaming Lifecycle (Cold-Hibernation + Standalone Overlay)

The primary goal is dedicating virtually **100% of CPU, RAM, and GPU** to the active game or emulator.

```mermaid
sequenceDiagram
    participant U as User
    participant L as oxipod-launcher
    participant S as Session Supervisor
    participant WM as oxipod-wm (X11)
    participant G as Game / Emulator
    participant O as oxipod-overlay

    U->>L: Selects game
    L->>L: Persists minimal navigation state
    L->>S: IPC: LaunchGame(app_id)
    L->>L: Exits process (Cold-hibernation -> 0 MB RAM/VRAM)
    S->>G: Spawns game in isolated process group / cgroup
    WM->>G: Assigns focus and borderless fullscreen

    U->>WM: Presses global shortcut (Guide button / hotkey)
    WM->>O: IPC: OpenOverlay
    O->>WM: Creates gpui window on top-most overlay layer
    U->>O: Selects "Exit Game"
    O->>S: IPC: StopActiveGame (SIGTERM -> SIGKILL fallback)
    O->>O: Closes window & frees Vulkan context
    G-->>S: Game process exits
    S->>L: Respawns oxipod-launcher (restores saved state)
    WM->>L: Restores fullscreen focus to launcher
```

### Cold-Hibernation & `gpui` Rendering
Both `oxipod-launcher` and `oxipod-overlay` use **`gpui`** (Vulkan via `blade-graphics` on X11, with automatic `lavapipe` software Vulkan fallback on GPUs lacking hardware Vulkan across `x86_64` and `ARM64` SBCs).
- **Launcher (`oxipod-launcher`)**: On game launch, saves minimal UI state (active tab, selection) and **exits completely** (0 MB RAM, 0 MB VRAM, 0% CPU). The session supervisor respawns it immediately when the game exits.
- **Overlay (`oxipod-overlay`)**: Stays dormant with no open window or Vulkan context until triggered by the global shortcut. Provides full SteamOS Quick Access functionality from v1: exit game, volume, brightness, Wi-Fi, Bluetooth, power profile, and switch to Development Mode.

---

## 4. Custom X11 Window Manager (`oxipod-wm`)

- Written in pure Rust using `x11rb`.
- **Borderless fullscreen by default** (no window decorations).
- **Three-layer model**:
  1. Base layer: `oxipod-launcher` (when active).
  2. Application layer: Active game / emulator / Steam / Epic window.
  3. Overlay layer: `oxipod-overlay` (top-most when visible; captures keyboard/gamepad input while open).
- **Global shortcuts**: Grabs configured keyboard shortcuts (`GrabKey`) and listens to gamepad Guide/Home events via `oxipod-sys` (`evdev`) to toggle `oxipod-overlay`.

---

## 5. Hardware & Driver Abstraction (`oxipod-sys` + `oxipod-installer`)

Designed to run on any Linux distribution across `x86_64` and `ARM64` SBCs from day 1:
- **Hardware discovery**: Reads `sysfs` (`/sys/bus/pci`, `/sys/bus/usb`, `/sys/class/drm`, `/sys/class/net`, `/sys/class/power_supply`).
- **GPU**: Detects Intel (`i915`/`xe`), AMD (`amdgpu`/`radeon`), NVIDIA, and ARM SBCs (`v3dv`, `panfrost`/`panvk`, `freedreno`) and configures the optimal Vulkan/OpenGL/Mesa stack (including `lavapipe` fallback where needed).
- **Network (Wi-Fi)**: Unified trait supporting `iwd` (preferred for low footprint), `NetworkManager`, and `wpa_supplicant`.
- **Bluetooth**: `BlueZ` over D-Bus (`zbus` in pure Rust) for gamepads and audio devices.
- **Audio**: Auto-detects `PipeWire` (preferred) or `PulseAudio`/`ALSA`.
- **Power & Performance**: CPU governors (`powersave`, `schedutil`, `performance`) and backlight control via `/sys/class/backlight`.

---

## 6. IPC Protocol (`oxipod-core`)

All Oxipod processes communicate over **Unix Domain Sockets** in `/run/oxipod/` (or `$XDG_RUNTIME_DIR/oxipod/`):
- `boot.sock`: Mode control (Gaming/Dev) and service management.
- `wm.sock`: Window/focus control and overlay toggling.
- `sys.sock`: Hardware controls and telemetry (audio, brightness, Wi-Fi, BT, power, metrics).
- `launcher.sock`: Library queries, active game state, and remote game launch/stop.

Messages use compact binary serialization via **`postcard`** with length-prefixed framing defined in `oxipod-core`. `oxipod-http` bridges `postcard` <-> JSON for external HTTP/WebSocket clients without duplicating business logic.

---

## 7. Optional HTTP Control Server (`oxipod-http`)

- Independently installable optional daemon. When installed, it runs in **both Gaming Mode and Development Mode** with minimal overhead.
- Exposes a **REST API + WebSocket (live telemetry) + embedded minimal Web UI** compiled into the Rust binary:
  - Inspect system status (active mode, running game, CPU/RAM/temperature).
  - Switch between Gaming Mode and Development Mode.
  - Start/stop configured dev services (e.g., Docker).
  - Launch or stop games remotely.
  - Configure Wi-Fi, Bluetooth, volume, and power actions (reboot/shutdown/suspend).
- **Security**: Protected by API token/PIN authentication and configurable LAN-only binding.
