# Roadmap & Progress Dashboard — Oxipod

> **Last updated**: 2026-12-06

---

## Overall Phase Progress

| Phase | Name | Repositories | Status | Progress | Detailed Plan |
| :---: | :--- | :--- | :--- | :---: | :--- |
| **0** | Foundation, Design, and `oxipod-core` | Workspace, `oxipod-core` | 🟢 Completed | 100% | [phase-0-foundation.md](phase-0-foundation.md) |
| **1** | Dual-Mode Boot & Hardware Abstraction | `oxipod-sys`, `oxipod-boot` | 🟢 Completed | 100% | [phase-1-boot-and-sys.md](phase-1-boot-and-sys.md) |
| **2** | Custom X11 WM & In-Game Overlay | `oxipod-wm`, `oxipod-overlay` | 🟢 Completed | 100% | [phase-2-x11-wm-overlay.md](phase-2-x11-wm-overlay.md) |
| **3** | Ultra-Lightweight Launcher, Cold-Hibernation & Providers | `oxipod-launcher` | 🟢 Completed | 100% | [phase-3-launcher.md](phase-3-launcher.md) |
| **4** | Optional HTTP Control Server & Universal Installer | `oxipod-http`, `oxipod-installer` | 🟢 Completed | 100% | [phase-4-http-and-installer.md](phase-4-http-and-installer.md) |

---

## Status Legend
- ⚪ **Pending**: Not started yet.
- 🟡 **In Progress**: Active work underway.
- 🟢 **Completed**: All exit criteria verified.
- 🔴 **Blocked**: Waiting on a decision or external dependency.

---

## Strategic Build Order

1. **Contract first (`oxipod-core`)**: Establish shared domain types, length-prefixed `postcard` IPC, and TOML config schemas before writing any daemon or UI.
2. **OS foundation second (`oxipod-sys` + `oxipod-boot`)**: Validate dual-mode boot (Gaming vs. Headless Dev/Docker) and hardware/driver discovery early on both `x86_64` and `ARM64`.
3. **Minimal graphics stack third (`oxipod-wm` + `oxipod-overlay`)**: Verify X11 fullscreen management, global shortcut capture, and the standalone `gpui` Quick Access overlay before building the launcher.
4. **Launcher fourth (`oxipod-launcher`)**: Build the `gpui` launcher, modular game providers (emulators, Steam, Epic), and cold-hibernation lifecycle on top of a proven WM and overlay.
5. **Remote control & distribution fifth (`oxipod-http` + `oxipod-installer`)**: Expose remote control over existing IPC sockets and ship the distro-agnostic hardware/driver installer.
