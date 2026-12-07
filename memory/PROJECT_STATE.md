# Project State — Oxipod

> **Last updated**: 2026-12-06  
> **Active phase**: Phase 1 — Dual-Mode Boot & Hardware Abstraction (`oxipod-sys`, `oxipod-boot`)  
> **Overall status**: Phase 0 completed (`oxipod-core` implemented, tested, and registered as a submodule) — ready to start Phase 1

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
| `oxipod-core` | Yes | Pending | Completed (v0.1.0, tested) |
| `oxipod-sys` | No | Pending | Designed |
| `oxipod-boot` | No | Pending | Designed |
| `oxipod-wm` | No | Pending | Designed |
| `oxipod-overlay` | No | Pending | Designed |
| `oxipod-launcher` | No | Pending | Designed |
| `oxipod-http` | No | Pending | Designed |
| `oxipod-installer` | No | Pending | Designed |

---

## Immediate Next Step

Bootstrap `repos/oxipod-sys` following `.agents/skills/repo-bootstrap/SKILL.md` and begin Phase 1 (`plans/phase-1-boot-and-sys.md`): hardware discovery (`sysfs` / DRM) and distro-agnostic OS traits.
