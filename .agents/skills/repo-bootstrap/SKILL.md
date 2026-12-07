---
name: repo-bootstrap
description: >-
  Initializes a new Oxipod Rust repository inside repos/ following organization
  conventions (English-only docs, GPL-3.0-only license, Cargo.toml metadata,
  standard formatting, git init with Conventional Commits, and memory/plan sync).
---

# Skill: `repo-bootstrap`

Use this procedure whenever creating one of the repositories from `docs/REPOSITORIES.md`.

## Steps

1. **Verify Design**:
   - Confirm the repository is listed in `docs/REPOSITORIES.md` and matches the active phase in `plans/`.
   - Verify `repos/<name>` does not already exist.

2. **Initialize Rust Crate, Git Repo & Submodule**:
   - Create `repos/<name>` with `cargo init --lib` (for library crates like `oxipod-core`) or `cargo init --bin` (for binaries).
   - Configure the GitHub remote inside `repos/<name>` (do not push):
     `git remote add origin https://github.com/Oxipod/<name>.git`
   - Register `repos/<name>` as a Git submodule in the root superproject's `.gitmodules` (pointing to `https://github.com/Oxipod/<name>.git`).

3. **Configure Standard `Cargo.toml` & License**:
   - Set `version = "0.1.0"`, `edition = "2021"` (or `2024` per `memory/DECISIONS.md`), `description`, `repository = "https://github.com/Oxipod/<name>"`, and `license = "GPL-3.0-only"`.
   - Add a `LICENSE` file with the GNU GPLv3 text.
   - For binaries, include the `[profile.release]` section from `.agents/rules/rust-standards.md`.

4. **Create English Documentation**:
   - Write `repos/<name>/README.md` in English covering purpose, internal dependencies, and build/test commands.

5. **Validate**:
   - Run `cargo fmt --check`, `cargo clippy --all-targets -- -D warnings`, and `cargo test` inside `repos/<name>`.
   - Make an initial commit using Conventional Commits (e.g., `chore: bootstrap oxipod-core repository`).

6. **Sync Project State**:
   - Follow the `progress-sync` skill to update `memory/PROJECT_STATE.md` and `plans/`.
