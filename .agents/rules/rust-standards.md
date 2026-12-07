# Rust Standards for Oxipod

Apply these rules across all crates and binaries under `repos/oxipod-*`.

## 1. Readability & Linear Control Flow (Mandatory)
- **English only**: All identifiers, comments, doc comments (`///`), error messages, and log lines must be in clear English.
- **Standard formatting**: Always run `cargo fmt` with standard `rustfmt` settings. Never fight the standard formatter.
- **No jumping around**: Keep logic cohesive and easy to read top-to-bottom in a single place.
  - Do NOT split trivial 5-line operations into separate files or layers of wrapper structs/traits unless there is a concrete polymorphism or reuse boundary (such as a testable OS/hardware trait).
  - Keep related data structures and their direct behavior together in the same module.
  - Prefer explicit, plain Rust over clever macro magic or deeply nested chained combinators.
  - Use early returns (`let ... else { return ...; }`, `?`) to keep indentation flat and readable.

## 2. Low-Resource Philosophy (`x86_64` + `ARM64` SBCs)
- Minimize allocations in hot paths (WM event loop, input polling, overlay trigger).
- Prefer lightweight, pure-Rust crates (`x11rb`, `postcard`, `zbus`, `evdev`, `serde`, `toml`, `tracing`).
- Never enable `default-features` blindly on large crates (e.g., avoid `tokio` with `full`); enable only the exact features needed.
- Use size- and efficiency-oriented release profiles for binaries:
  ```toml
  [profile.release]
  opt-level = "z" # or 3 for performance-critical loops
  lto = true
  codegen-units = 1
  strip = true
  panic = "abort"
  ```

## 3. Quality & Safety
- **License**: `GPL-3.0-only` in every `Cargo.toml`.
- **Error handling**: Use `thiserror` in libraries (`oxipod-core`, `oxipod-sys`) and typed errors or `anyhow` in binaries. Avoid `.unwrap()` / `.expect()` on recoverable runtime paths.
- **Required checks before finishing any change**:
  - `cargo fmt --check`
  - `cargo clippy --all-targets -- -D warnings`
  - `cargo test`
- **`unsafe` code**: Allowed only when strictly necessary (FFI, kernel/X11 calls without safe wrappers) and MUST always include a `// SAFETY: ...` comment.

## 4. Modularity & IPC
- Never duplicate IPC message types or config schemas across binaries: all shared contracts live in `oxipod-core` (serialized with `postcard`).
- Keep OS/hardware boundaries (DRM, init systems, Wi-Fi, Bluetooth, Audio) behind simple, testable traits so unit tests run cleanly without root or real hardware.
