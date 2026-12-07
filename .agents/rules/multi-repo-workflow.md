# Multi-Repository & Submodule Workflow (`github.com/Oxipod`)

The workspace root is a Git **superproject** (`https://github.com/Oxipod/oxipod.git`). Every Oxipod library and binary is its own independent Git repository under `https://github.com/Oxipod/<repo-name>.git` and is registered inside the root repository as a **Git submodule** at `repos/<repo-name>`.

## Repository & Submodule Conventions
- Root superproject: `https://github.com/Oxipod/oxipod.git` (holds `docs/`, `assets/`, `plans/`, `memory/`, `.agents/`, and `.gitmodules`).
- Submodules live at `repos/<repo-name>` pointing to `https://github.com/Oxipod/<repo-name>.git`.
- Repository names are lowercase with the `oxipod-` prefix (e.g., `oxipod-core`, `oxipod-wm`, `oxipod-launcher`).
- When adding a new repository to `repos/<repo-name>`, register it as a Git submodule in the root repository (`.gitmodules`) so `git clone --recursive` checks out the entire ecosystem.
- After committing changes inside a submodule, update the submodule pointer in the root superproject with a Conventional Commit (e.g., `chore(submodules): bump oxipod-core pointer`).
- Every submodule repository must include:
  - `README.md` in English explaining its role, dependencies, and build/test commands.
  - `LICENSE` containing the `GPL-3.0-only` license text.
  - `Cargo.toml` with `license = "GPL-3.0-only"` and `repository = "https://github.com/Oxipod/<repo-name>"`.
  - Standard Rust `.gitignore` (`/target`, etc.).
  - Self-contained unit and integration tests.

## Commit Convention (Strict)
- **Always in English**.
- **Always use Conventional Commits**:
  - `feat:` — new feature or capability
  - `fix:` — bug fix
  - `chore:` — maintenance, dependencies, tooling, scaffolding
  - `docs:` — documentation, ADRs, READMEs, plans
  - `refactor:` — code restructuring without behavior change
  - `perf:` — performance or resource-usage improvement
  - `test:` — adding or updating tests
  - `build:` / `ci:` — build system or CI changes
- Optional scope in parentheses when helpful: e.g., `feat(ipc): add length-prefixed postcard framing`.
- Never run `git push` without explicit user authorization.

## Local Multi-Repo Development
- Before crates are published, dependent repos may reference `oxipod-core` or `oxipod-sys` via `path = "../oxipod-core"` or local `.cargo/config.toml` `[patch]` overrides.
- When changing any shared contract in `oxipod-core`, check all dependent repositories and record the impact in `memory/PROJECT_STATE.md`.
- Record major architectural changes in a new ADR under `docs/adr/NNNN-title.md` and log them in `memory/DECISIONS.md`.
