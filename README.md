<p align="center">
  <img src="assets/brand/oxipod-horizontal.svg" alt="Oxipod" width="440" />
</p>

<p align="center">
  <strong>Ultra-lightweight Linux gaming environment &amp; unified launcher built 100% in Rust.</strong>
</p>

<p align="center">
  <a href="docs/ARCHITECTURE.md">Architecture</a> &middot;
  <a href="docs/BRAND_IDENTITY.md">Brand &amp; UI</a> &middot;
  <a href="docs/REPOSITORIES.md">Repositories</a> &middot;
  <a href="plans/ROADMAP.md">Roadmap</a> &middot;
  <a href="#license">GPL-3.0-only</a>
</p>

---

## Overview

**Oxipod** turns any Linux machine — from low-resource `x86_64` PCs and recycled laptops to `ARM64` SBCs (Raspberry Pi, Orange Pi, etc.) — into a fast, distraction-free gaming console without giving up its usefulness as a headless server or development machine.

Inspired by the clean, controller-first ergonomics of **SteamOS**, Oxipod brings all your games together into a **single unified library** (Steam, Epic Games, emulators, and local Linux games) while squeezing every drop of performance out of modest hardware.

---

## Key Features

- **100% Rust**: Compact native binaries, minimal RAM/CPU overhead, zero garbage collector, and first-class support for `x86_64` and `ARM64` from day 1.
- **Unified Game Library**: Games from Steam, Epic Games (`legendary`), RetroArch, standalone emulators, and native installs live together seamlessly under `Home`, `Library`, and `Collections` — no storefront silos.
- **Cold-Hibernation Idle Mode**: When launching a game, `oxipod-launcher` persists its minimal navigation state and exits completely (**0 MB RAM / 0 MB VRAM / 0% CPU**), then respawns immediately when the game finishes.
- **Custom X11 Window Manager (`oxipod-wm`)**: Purpose-built in pure Rust (`x11rb`) for borderless fullscreen gaming with zero compositor bloat.
- **Standalone In-Game Overlay (`oxipod-overlay`)**: Separate `gpui` process inspired by SteamOS Quick Access. Stays dormant (0 VRAM) until summoned via global shortcut to exit games, adjust volume/brightness, toggle Wi-Fi/Bluetooth, inspect live telemetry, or switch modes.
- **Automatic Dual-Mode Boot (`oxipod-boot`)**:
  - **Display connected -> Gaming Mode**: Launches the minimal X11 + gaming stack while keeping heavy dev services (such as Docker) stopped.
  - **No display connected (headless) -> Development Mode**: Skips X11 and all gaming processes, automatically starting configured dev services (`docker`, `sshd`, etc.). Plugging in a monitor later never interrupts running dev workloads.
- **Distro-Agnostic Linux**: Works across Linux distributions (`systemd` MVP + `OpenRC`/`runit` adapters) with automatic hardware discovery and optimal driver selection (GPU, Wi-Fi, Bluetooth, Audio).
- **Optional HTTP Control Server (`oxipod-http`)**: Independently installable daemon with REST + WebSocket API and an embedded dark-mode Web UI to control modes, services, games, and power over your LAN.

---

## Quick Install (`x86_64` Linux)

Install prebuilt `x86_64` release binaries, optimal hardware drivers (`dnf` / `pacman` / `apt` / `apk` / `zypper`), default configs in `/etc/oxipod/`, and init units (`systemd` / `OpenRC` / `runit`):

```bash
curl -fsSL https://raw.githubusercontent.com/Oxipod/oxipod/main/install.sh | bash
```

To also install and enable the optional `oxipod-http` remote Web UI & REST server:

```bash
curl -fsSL https://raw.githubusercontent.com/Oxipod/oxipod/main/install.sh | OXIPOD_HTTP=1 bash
```

---

## Architecture & Submodules

This root repository (`github.com/Oxipod/oxipod`) acts as the **superproject** containing documentation, brand assets, plans, and agent configuration. Every Oxipod library and binary lives in its own independent GitHub repository under [`github.com/Oxipod`](https://github.com/Oxipod) and is tracked here as a **Git submodule** inside `repos/`.

| Submodule Path | Repository | Type | Responsibility |
| :--- | :--- | :--- | :--- |
| `repos/oxipod-core` | [`Oxipod/oxipod-core`](https://github.com/Oxipod/oxipod-core) | Lib crate | Shared domain types, length-prefixed `postcard` IPC over Unix sockets, TOML config |
| `repos/oxipod-sys` | [`Oxipod/oxipod-sys`](https://github.com/Oxipod/oxipod-sys) | Lib + Daemon | Distro-agnostic hardware discovery & backends (GPU, Wi-Fi, BT, Audio, Power, Input) |
| `repos/oxipod-boot` | [`Oxipod/oxipod-boot`](https://github.com/Oxipod/oxipod-boot) | Binary | DRM display detection & Gaming vs. Headless Development Mode orchestrator |
| `repos/oxipod-wm` | [`Oxipod/oxipod-wm`](https://github.com/Oxipod/oxipod-wm) | Binary | Custom borderless-fullscreen X11 Window Manager (`x11rb`) with overlay layer |
| `repos/oxipod-overlay` | [`Oxipod/oxipod-overlay`](https://github.com/Oxipod/oxipod-overlay) | Binary | Standalone `gpui` SteamOS-style Quick Access overlay triggered by global shortcut |
| `repos/oxipod-launcher` | [`Oxipod/oxipod-launcher`](https://github.com/Oxipod/oxipod-launcher) | Binary | Unified `gpui` gaming launcher with cold-hibernation & modular game providers |
| `repos/oxipod-http` | [`Oxipod/oxipod-http`](https://github.com/Oxipod/oxipod-http) | Binary (Optional) | Optional HTTP/WebSocket control server with embedded Web UI & token/PIN auth |
| `repos/oxipod-installer` | [`Oxipod/oxipod-installer`](https://github.com/Oxipod/oxipod-installer) | Binary | Distro-agnostic installer & optimal hardware/driver provisioner |

### Cloning the Workspace

```bash
git clone --recursive https://github.com/Oxipod/oxipod.git
cd oxipod
```

To pull updates for all submodules later:

```bash
git submodule update --init --recursive
```

---

## Workspace Layout

```text
.
├── README.md                 # Project overview and submodule index
├── AGENTS.md                 # AI agent guidelines and coding standards
├── .agents/                  # Agent rules and reusable skills
├── assets/                   # Official minimal SVG logos and UI concepts
│   └── brand/
├── docs/                     # Technical architecture, brand spec, repo catalog, ADRs
│   ├── ARCHITECTURE.md
│   ├── BRAND_IDENTITY.md
│   ├── REPOSITORIES.md
│   └── adr/
├── memory/                   # Persistent project state, decisions, and context
├── plans/                    # Phased roadmap and progress tracker
└── repos/                    # Git submodules for each github.com/Oxipod/* repository
```

---

## Development Standards

- **Language**: All code, comments, documentation, and commit messages are strictly in **English**.
- **Commits**: [Conventional Commits](https://www.conventionalcommits.org/) (`feat:`, `fix:`, `chore:`, `docs:`, `refactor:`, `perf:`, `test:`).
- **Code Style**: Standard `cargo fmt` (`rustfmt`), zero `clippy -D warnings`, and clear, linear, readable code without unnecessary indirection.

---

## Roadmap & Status

Phases 0–4 are completed across all 8 repositories and verified end-to-end. Track details in [plans/ROADMAP.md](plans/ROADMAP.md) and [memory/PROJECT_STATE.md](memory/PROJECT_STATE.md).

---

## License

All repositories under the **Oxipod** organization are licensed under the **GNU General Public License v3.0 only (`GPL-3.0-only`)**.
