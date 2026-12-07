# Phase 4: Optional HTTP Control Server (`oxipod-http`) & Universal Installer (`oxipod-installer`)

- **Status**: 🟢 Completed (100%)
- **Dependencies**: Phases 0–3
- **Goal**: Ship the optional HTTP/WebSocket control server with embedded Web UI and the distro-agnostic hardware/driver installer.

---

## Tasks

### 4.1 `oxipod-http` Repository (Optional)
- [x] Bootstrap `repos/oxipod-http` using the `repo-bootstrap` skill.
- [x] Build a lightweight Rust HTTP/WebSocket daemon running in both Gaming and Development modes when installed.
- [x] Bridge `postcard` IPC sockets (`boot.sock`, `sys.sock`, `wm.sock`, `launcher.sock`) to JSON REST/WebSocket endpoints:
  - [x] `GET /api/status` (active mode, running game, CPU/RAM/Temp).
  - [x] `POST /api/mode` (switch between `gaming` and `dev`).
  - [x] `GET/POST /api/services` (start/stop dev services like `docker`).
  - [x] `GET /api/games`, `POST /api/games/:id/launch`, `POST /api/games/stop`.
  - [x] `POST /api/power` (reboot, shutdown, suspend).
- [x] Add token/PIN authentication and configurable LAN-only binding.
- [x] Embed a minimal, mobile-friendly Web UI directly inside the Rust binary.

### 4.2 `oxipod-installer` Repository
- [x] Bootstrap `repos/oxipod-installer` using the `repo-bootstrap` skill.
- [x] Implement Linux distro and package manager detection (`pacman`, `apt`, `dnf`, `apk`, `zypper`).
- [x] Implement optimal driver selection matrix powered by `oxipod-sys` hardware discovery (`x86_64` and `ARM64`):
  - [x] GPU drivers (Intel, AMD, NVIDIA, ARM SBC `v3dv`/`panfrost`/`panvk`, plus `lavapipe` fallback when needed).
  - [x] Wi-Fi (`iwd` + firmware) and Bluetooth (`bluez`).
  - [x] Audio (`pipewire` / `alsa`).
- [x] Implement modular component selection (core gaming stack, optional `oxipod-http`, emulators, dev service profile such as Docker).
- [x] Generate and enable init system units (`systemd` / `OpenRC` / `runit`) for automatic dual-mode boot.
- [x] Validate end-to-end installation on at least 2 distinct Linux distributions (staged tests across Arch/`systemd`, Debian/`systemd`, and Alpine/`OpenRC` + live host Debian 12 inspection/dry-run).

---

## Phase 4 Exit Criteria
Any supported `x86_64` or `ARM64` Linux machine can install Oxipod via `oxipod-installer`, receive optimal drivers, boot automatically into Gaming or Dev Mode, and optionally be controlled over the LAN via `oxipod-http`.
