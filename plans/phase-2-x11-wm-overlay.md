# Phase 2: Custom X11 Window Manager (`oxipod-wm`) & Overlay (`oxipod-overlay`)

- **Status**: 🟢 Completed (100%)
- **Dependencies**: Phase 0 (`oxipod-core`), Phase 1 (`oxipod-sys`)
- **Goal**: Build the ultra-lightweight X11 Window Manager and the standalone SteamOS Quick Access-style `gpui` overlay triggered via global shortcut.

---

## Tasks

### 2.1 `oxipod-wm` Repository
- [x] Bootstrap `repos/oxipod-wm` using the `repo-bootstrap` skill.
- [x] Connect to X11 with `x11rb` and claim WM ownership (`SubstructureRedirect`).
- [x] Implement automatic borderless fullscreen management for games, emulators, and launcher.
- [x] Implement the 3-layer window stack:
  - [x] Base layer (`oxipod-launcher`).
  - [x] Active application layer (exclusive focus for the running game/emulator).
  - [x] Top-most overlay layer (`oxipod-overlay` when visible).
- [x] Implement global keyboard shortcut grabs (`GrabKey`) and integrate gamepad Guide/Home events from `oxipod-sys`.
- [x] Expose window, focus, and overlay toggle controls over `wm.sock`.
- [x] Verify end-to-end inside `Xephyr` / `Xvfb` for safe local development.

### 2.2 `oxipod-overlay` Repository
- [x] Bootstrap `repos/oxipod-overlay` using the `repo-bootstrap` skill.
- [x] Build a dormant daemon that only creates its `gpui` window and Vulkan context when opened (0 VRAM while hidden).
- [x] Implement full SteamOS Quick Access v1 panel (controller + keyboard navigable):
  - [x] **Exit Game** (clean `SIGTERM` with `SIGKILL` fallback to the game's process group) and return to launcher.
  - [x] Audio volume and screen brightness controls (via `oxipod-sys`).
  - [x] Wi-Fi and Bluetooth quick toggles/management (via `oxipod-sys`).
  - [x] Power profile selector (powersave/balanced/performance) and basic telemetry (CPU/RAM/Temp).
  - [x] Power actions (suspend, reboot, shutdown) and explicit switch to **Development Mode** (via `oxipod-boot`).
- [x] Verify closing the overlay frees its Vulkan window/context and restores exact focus to the underlying game.

---

## Phase 2 Exit Criteria
Inside `Xephyr` (and real X11), a test game runs fullscreen under `oxipod-wm`; pressing the global shortcut opens `oxipod-overlay` on top, controls system settings, and cleanly exits the game.
