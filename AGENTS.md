# Oxipod — Agent Guidelines (`AGENTS.md`)

This file governs all AI agents working in the **Oxipod** workspace (current directory: `/home/ismael/Dev/oxibay`, GitHub organization: `github.com/Oxipod`).

---

## 1. Golden Rules

1. **Everything ALWAYS in English**: All code, comments, docstrings, commit messages, documentation, ADRs, plans, and memory files MUST be written strictly in English.
2. **Conventional Commits**: Every Git commit MUST use Conventional Commits nomenclature (`feat:`, `fix:`, `chore:`, `docs:`, `refactor:`, `perf:`, `test:`, `build:`, `ci:`) in English.
3. **Readable, Linear Code with Standard Formatting**:
   - Always format code with standard `cargo fmt` (`rustfmt`).
   - Write clear, direct, top-to-bottom code that is easy to read in place.
   - Avoid unnecessary indirection, premature abstractions, or scattering tiny single-use helpers across multiple files so readers never have to jump back and forth to understand what the code does.
4. **Read Memory First**: Before starting any non-trivial task, read `memory/PROJECT_STATE.md`, `memory/DECISIONS.md`, and the active phase plan in `plans/`.
5. **100% Rust & Low-Resource First**: All services, libraries, UIs (`gpui`), WM, overlay, HTTP server, and installer are written in Rust. Evaluate every dependency by its RAM, CPU, binary size, and cross-compilation impact (`x86_64` and `ARM64`).
6. **Distro-Agnostic Linux**: Never hard-code assumptions about a single distro or init system; isolate OS integrations behind clean traits (`ServiceManager`, etc.).
7. **Sync Memory and Plans**: After completing any milestone or technical decision, update `memory/PROJECT_STATE.md`, `memory/DECISIONS.md`, and the progress checkboxes in `plans/`.

---

## 2. Quick Reference Map

- **System Architecture**: `docs/ARCHITECTURE.md`
- **Repository Catalog**: `docs/REPOSITORIES.md`
- **ADRs**: `docs/adr/`
- **Persistent Memory**: `memory/PROJECT_STATE.md`, `memory/DECISIONS.md`, `memory/CONTEXT.md`
- **Plans & Progress**: `plans/ROADMAP.md` and `plans/phase-*.md`
- **Local Repositories**: `repos/<repo-name>`

---

## 3. Additional Rules & Skills

- Rust readability, formatting, and performance rules: `.agents/rules/rust-standards.md`
- Multi-repo Git/GitHub (`Oxipod`) workflow: `.agents/rules/multi-repo-workflow.md`
- Skill to initialize a new Oxipod Rust repository: `.agents/skills/repo-bootstrap/SKILL.md`
- Skill to sync progress and memory: `.agents/skills/progress-sync/SKILL.md`
