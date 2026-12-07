# Phase 3: Ultra-Lightweight Launcher (`oxipod-launcher`), Cold-Hibernation & Providers

- **Status**: ⚪ Pending (0%)
- **Dependencies**: Phases 0, 1, and 2
- **Goal**: Build the controller-first `gpui` gaming launcher with modular game providers (emulators, Steam, Epic) and cold-hibernation during gameplay.

---

## Tasks

### 3.1 Launcher Core & Cold-Hibernation
- [ ] Bootstrap `repos/oxipod-launcher` using the `repo-bootstrap` skill.
- [ ] Build the controller-first `gpui` UI with a **unified game library** (`Home`, `Library`, `Collections` — never split into storefront tabs for Steam/Epic/Emulators), plus system settings.
- [ ] Implement game launch supervision (isolated process group/cgroup, optimal GPU/driver environment variables).
- [ ] Implement **Cold-Hibernation**:
  - [ ] On game launch: persist minimal UI state (tab, selection) to disk/IPC and **exit the launcher process** (0 MB RAM, 0 MB VRAM, 0% CPU).
  - [ ] On game exit (normal or via `oxipod-overlay`): session supervisor immediately respawns `oxipod-launcher` and restores previous UI state.
  - [ ] Benchmark launch/respawn latency on `x86_64` and `ARM64`.

### 3.2 Modular Game Providers
- [ ] Define a clean `GameProvider` trait (library scan, metadata, launch command).
- [ ] **Emulator provider**:
  - [ ] Declarative TOML profiles for any emulator (RetroArch + standalone: Dolphin, PCSX2, PPSSPP, DuckStation, custom binaries).
  - [ ] Fast ROM directory scanning per system.
- [ ] **Steam provider**:
  - [ ] Native parsing of local Steam libraries (`libraryfolders.vdf` and `appmanifest_*.acf`) and direct launch.
- [ ] **Epic Games provider**:
  - [ ] Lightweight integration via `legendary` CLI and Wine/Proton launch configuration.
- [ ] **Local / GOG provider**: native Linux binaries, scripts, AppImages, and future GOG integration.

### 3.3 Settings Integration & IPC
- [ ] Integrate Wi-Fi, Bluetooth, Audio, Power, and Dev Mode controls via `oxipod-sys` and `oxipod-boot`.
- [ ] Expose library queries and remote launch/stop commands over `launcher.sock`.

---

## Phase 3 Exit Criteria
Users can browse emulators, Steam, and Epic games in `oxipod-launcher`, launch a game while the launcher exits completely (0 MB RAM/VRAM), open `oxipod-overlay` via shortcut, and return smoothly to the restored launcher on exit.
