# ADR-0001: Initial Architecture and Multi-Repository Split

- **Status**: Accepted
- **Date**: 2026-12-06
- **Context**: Founding architecture for **Oxipod** (formerly `oxibay`), an ultra-lightweight Rust gaming ecosystem for low-resource Linux hardware with headless Development Mode and optional HTTP remote control.

## Decisions

1. **Single Primary Language: Rust**
   - All core libraries, daemons, WM, overlay, launcher, HTTP server, and installer will be written in Rust to minimize RAM/CPU usage and avoid heavy runtimes (Electron, JVM, Python, Node).

2. **Multi-Repository Architecture under `github.com/Oxipod`**
   - Split the ecosystem into 8 strictly scoped repositories: `oxipod-core`, `oxipod-sys`, `oxipod-boot`, `oxipod-wm`, `oxipod-overlay`, `oxipod-launcher`, `oxipod-http`, and `oxipod-installer`.
   - Enables modular installation (e.g., `oxipod-http` is completely optional; headless dev boxes do not require graphics components).

3. **X11 + Custom Window Manager (`oxipod-wm`)**
   - X11 is chosen for its broad compatibility with older GPUs, SBCs, and emulators, and for the simplicity of building a minimal, compositor-free Rust WM (`x11rb`).

4. **Process Separation Between `oxipod-launcher` and `oxipod-overlay`**
   - The launcher exits/hibernates while gaming to free all resources.
   - `oxipod-overlay` runs as a separate process and repository, triggered by a global shortcut to manage or exit the running game.

5. **Dual-Mode Boot via Display Detection (`oxipod-boot`)**
   - Presence of a connected DRM display at boot automatically selects Gaming Mode vs. Development Mode (headless).
   - Heavy development services (such as Docker) stay stopped in Gaming Mode to preserve system resources.

6. **Local IPC over Unix Domain Sockets (`oxipod-core`)**
   - All daemons communicate via typed messages over local Unix sockets, decoupling components and allowing `oxipod-http` to act as a thin remote facade.

## Consequences

- **Positive**: High modularity, minimal memory footprint, clean testing boundaries, and incremental phase-by-phase delivery.
- **Trade-offs**: Coordinated versioning of `oxipod-core` across repositories; mitigated via IPC contract tests and local `path` overrides during development.
