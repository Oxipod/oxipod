# Phase 0: Foundation, Design, and `oxipod-core`

- **Status**: 🟡 In Progress (65%)
- **Goal**: Finalize ecosystem architecture, establish engineering standards, lock in technical decisions, and build the shared `oxipod-core` library.

---

## Tasks

### 0.1 Workspace Structure & Initial Design
- [x] Create workspace directory structure (`docs/`, `memory/`, `plans/`, `repos/`, `.agents/`).
- [x] Document global technical architecture (`docs/ARCHITECTURE.md`) and ADR-0001.
- [x] Define the 8-repository catalog under `github.com/Oxipod` (`docs/REPOSITORIES.md`).
- [x] Configure agent rules and skills (`AGENTS.md`, `.agents/rules/`, `.agents/skills/`).
- [x] Initialize persistent memory (`memory/PROJECT_STATE.md`, `DECISIONS.md`, `CONTEXT.md`).
- [x] Design Oxipod brand identity, logo assets (`assets/brand/`), and SteamOS-inspired dark UI/UX spec (`docs/BRAND_IDENTITY.md`).
- [x] Review and approve overall architecture with the user (`/grill-me` + ADR-0002).

### 0.2 Pre-Code Technical & Style Decisions
- [x] Select official license for all `Oxipod` repositories (`GPL-3.0-only`).
- [x] Choose IPC wire format (length-prefixed binary `postcard` over Unix Domain Sockets).
- [x] Select UI stack and idle strategy (`gpui` for launcher & overlay; cold-hibernation for launcher).
- [x] Lock in hardware targets (`x86_64` + `ARM64` SBCs), hotplug behavior, and init abstraction (`ServiceManager` trait).
- [x] Enforce English-only project language, Conventional Commits, standard `rustfmt` formatting, and linear readable code style.

### 0.3 `oxipod-core` Repository
- [ ] Bootstrap `repos/oxipod-core` using the `repo-bootstrap` skill.
- [ ] Define shared domain models (`SystemMode`, `GameEntry`, `ProviderKind`, `ServiceSpec`, `HardwareInfo`).
- [ ] Implement length-prefixed `postcard` IPC transport and typed messages over Unix Domain Sockets.
- [ ] Implement TOML configuration loader and validation (`/etc/oxipod/`, `~/.config/oxipod/`).
- [ ] Add thorough unit tests (serialization, socket framing, config) and pass `cargo fmt --check` and `cargo clippy --all-targets -- -D warnings`.

---

## Phase 0 Exit Criteria
`oxipod-core` compiles cleanly with zero warnings, passes all IPC contract tests, and provides a clear, readable foundation for every dependent Oxipod repository.
