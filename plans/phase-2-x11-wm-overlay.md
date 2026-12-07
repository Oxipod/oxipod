# Phase 2: Custom X11 Window Manager (`oxipod-wm`) & Overlay (`oxipod-overlay`)

- **Status**: ⚪ Pending (0%)
- **Dependencies**: Phase 0 (`oxipod-core`), Phase 1 (`oxipod-sys`)
- **Goal**: Build the ultra-lightweight X11 Window Manager and the standalone SteamOS Quick Access-style `gpui` overlay triggered via global shortcut.

---

## Tasks

### 2.1 `oxipod-wm` Repository
- [ ] Bootstrap `repos/oxipod-wm` using the `repo-bootstrap` skill.
- [ ] Connect to X11 with `x11rb` and claim WM ownership (`SubstructureRedirect`).
- [ ] Implement automatic borderless fullscreen management for games, emulators, and launcher.
- [ ] Implement the 3-layer window stack:
  - [ ] Base layer (`oxipod-launcher`).
  - [ ] Active application layer (exclusive focus for the running game/emulator).
  - [ ] Top-most overlay layer (`oxipod-overlay` when visible).
- [ ] Implement global keyboard shortcut grabs (`GrabKey`) and integrate gamepad Guide/Home events from `oxipod-sys`.
- [ ] Expose window, focus, and overlay toggle controls over `wm.sock`.
- [ ] Verify end-to-end inside `Xephyr` / `Xvfb` for safe local development.

### 2.2 `oxipod-overlay` Repository
- [ ] Bootstrap `repos/oxipod-overlay` using the `repo-bootstrap` skill.
- [ ] Build a dormant daemon that only creates its `gpui` window and Vulkan context when opened (0 VRAM while hidden).
- [ ] Implement full SteamOS Quick Access v1 panel (controller + keyboard navigable):
  - [ ] **Exit Game** (clean `SIGTERM` with `SIGKILL` fallback to the game's process group) and return to launcher.
  - [ ] Audio volume and screen brightness controls (via `oxipod-sys`).
  - [ ] Wi-Fi and Bluetooth quick toggles/management (via `oxipod-sys`).
  - [ ] Power profile selector (powersave/balanced/performance) and basic telemetry (CPU/RAM/Temp).
  - [ ] Power actions (suspend, reboot, shutdown) and explicit switch to **Development Mode** (via `oxipod-boot`).
- [ ] Verify closing the overlay frees its Vulkan window/context and restores exact focus to the underlying game.

---

## Phase 2 Exit Criteria
Inside `Xephyr` (and real X11), a test game runs fullscreen under `oxipod-wm`; pressing the global shortcut opens `oxipod-overlay` on top, controls system settings, and cleanly exits the game.
