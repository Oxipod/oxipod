# Project State — Oxipod

> **Last updated**: 2026-12-06  
> **Active phase**: Phases 0–4 Completed — Full Ecosystem Verified End-to-End  
> **Overall status**: All 8 core Oxipod repositories (`oxipod-core`, `oxipod-sys`, `oxipod-boot`, `oxipod-wm`, `oxipod-overlay`, `oxipod-launcher`, `oxipod-http`, `oxipod-installer`) are implemented, tested (`cargo fmt --check`, `cargo clippy -- -D warnings`, `cargo test`), registered as submodules, and verified together in a live multi-process `Xvfb` + IPC + HTTP smoke test.

---

## Executive Summary

The base **Oxipod** workspace is set up in English, and all core Phase 0 technical decisions are finalized (see `docs/adr/0002-technical-design-decisions.md` and `memory/DECISIONS.md`):
- **Target architectures**: `x86_64` and `ARM64` SBCs from day 1.
- **UI**: `gpui` in `oxipod-launcher` (with cold-hibernation -> 0 MB RAM/VRAM while gaming) and `oxipod-overlay` (full SteamOS Quick Access v1, window created on demand).
- **IPC**: Compact binary `postcard` (length-prefixed framing) over Unix Domain Sockets.
- **Boot / Init**: Preserves boot-time mode on monitor hotplug; init-agnostic `ServiceManager` trait (`systemd` MVP + `OpenRC`/`runit`).
- **Providers**: Declarative TOML emulator profiles (RetroArch + standalone), native Steam manifests, Epic Games via `legendary`.
- **HTTP Server**: Optional; runs in both Gaming and Dev modes when installed; REST + WebSocket + embedded Web UI + token/PIN auth.
- **License**: `GPL-3.0-only` across all `github.com/Oxipod` repositories.
- **Standards**: Everything strictly in English, Conventional Commits (`feat:`, `fix:`, `chore:`, etc.), standard `rustfmt` formatting, and linear, easy-to-read code without unnecessary indirection.

---

## Repository Status (`repos/`)

| Repository | Local Repo | GitHub Remote (`Oxipod`) | Status |
| :--- | :---: | :---: | :--- |
| `oxipod-core` | Yes | Published (`v0.1.0`) | Completed (v0.1.0, tested) |
| `oxipod-sys` | Yes | Published (`v0.1.0`) | Completed (v0.1.0, tested) |
| `oxipod-boot` | Yes | Published (`v0.1.0`) | Completed (v0.1.0, tested) |
| `oxipod-wm` | Yes | Published (`v0.1.0`) | Completed (v0.1.0, Xvfb tested) |
| `oxipod-overlay` | Yes | Published (`v0.1.0`) | Completed (v0.1.0, tested) |
| `oxipod-launcher` | Yes | Published (`v0.1.0`) | Completed (v0.1.0, tested) |
| `oxipod-http` | Yes | Published (`v0.1.0`) | Completed (v0.1.0, tested) |
| `oxipod-installer` | Yes | Published (`v0.1.0`) | Completed (v0.1.0, tested) |

---

## Immediate Next Step

Run `curl -fsSL https://raw.githubusercontent.com/Oxipod/oxipod/main/install.sh | bash` on target `x86_64` hardware (e.g., Fedora Minimal) or add `ARM64` release artifacts.
