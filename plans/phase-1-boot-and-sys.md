# Phase 1: Dual-Mode Boot (`oxipod-boot`) & System Layer (`oxipod-sys`)

- **Status**: 🟡 In Progress (50%)
- **Dependencies**: Phase 0 (`oxipod-core`)
- **Goal**: Implement distro-agnostic hardware/driver abstraction (`x86_64` + `ARM64`) and automatic Gaming vs. Headless Development Mode boot orchestration.

---

## Tasks

### 1.1 `oxipod-sys` Repository
- [x] Bootstrap `repos/oxipod-sys` using the `repo-bootstrap` skill.
- [x] Implement DRM display detection (`/sys/class/drm/card*-*/status`) behind a testable trait.
- [x] Implement hardware inventory (GPU PCI/DRM, Wi-Fi, Bluetooth, Audio, CPU/RAM/Temperature).
- [x] Implement distro-agnostic backend adapters:
  - [x] Wi-Fi (`iwd` preferred, fallback to `NetworkManager` / `wpa_supplicant`).
  - [x] Bluetooth (`BlueZ` via `zbus`).
  - [x] Audio (`PipeWire` / `ALSA`).
  - [x] Power & brightness (CPU governors, backlight, reboot/shutdown/suspend).
  - [x] Gamepad discovery (`evdev`) and Guide/Home shortcut listener.
- [x] Implement `oxipod-sysd` daemon serving `postcard` IPC on `sys.sock`.

### 1.2 `oxipod-boot` Repository
- [ ] Bootstrap `repos/oxipod-boot` using the `repo-bootstrap` skill.
- [ ] Implement boot-time mode selector:
  - [ ] Check overrides (`/etc/oxipod/boot.toml`, `/proc/cmdline`, temporary mode flag).
  - [ ] No display connected -> **Development Mode**.
  - [ ] Display connected -> **Gaming Mode**.
  - [ ] Preserve boot-time mode on monitor hotplug (never auto-kill running Dev Mode services).
- [ ] Implement init-agnostic `ServiceManager` trait:
  - [ ] `systemd` adapter (MVP).
  - [ ] `OpenRC` and `runit` secondary adapters.
  - [ ] Start `dev_services` (e.g., `docker`, `sshd`) only in Development Mode and keep them stopped in Gaming Mode.
  - [ ] Start the X11 gaming stack (`oxipod-wm`, `oxipod-overlay`, `oxipod-launcher`) only in Gaming Mode.
- [ ] Implement explicit mode switching (`oxipod-boot switch gaming|dev`) and `boot.sock` IPC.
- [ ] Add integration tests simulating connected and disconnected DRM outputs.

---

## Phase 1 Exit Criteria
On a Linux test system or VM, booting headless starts configured dev services (such as Docker) and skips X11; booting with a display skips dev services and brings up the gaming session.
