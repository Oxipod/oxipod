# Oxipod — Brand Identity & UI/UX Design System

This document defines the visual identity, color system, typography, and SteamOS-inspired unified UI/UX language for all **Oxipod** applications (`oxipod-launcher`, `oxipod-overlay`, and `oxipod-http`).

---

## 1. Brand Philosophy

**Oxipod** combines two simple ideas:
- **Oxi-** (Rust): precision, zero-overhead performance, and restrained Rust-orange accents.
- **-pod** (Capsule / Console): a clean, unified, distraction-free gaming and development appliance.

### Core Visual Rules
- **Radical minimalism**: No mechanical clutter, no gears, no heavy neon glows, no decorative borders. Every pixel serves clarity.
- **Strict dark-only theme**: Deep obsidian blacks (`#08080A`) and quiet carbon surfaces (`#101014`) let game artwork breathe naturally.
- **Restrained Rust-orange accent**: `#F97316` is used sparingly and purposefully — active focus ring (`2px`), slider fills, and active state indicators — never smeared across large buttons or backgrounds.
- **Unified Game Library (Non-Negotiable UX Rule)**: Games from Steam, Epic Games, emulators, and local installs live together in **one unified library**. Never silo the top navigation by storefront (`Steam | Epic | Emulators`). Providers operate transparently under the hood; the user simply sees their games.

---

## 2. Logo System

All brand assets live in `assets/brand/`:
- `assets/brand/oxipod-mark.svg` — Ultra-minimal 2-shape mark (capsule outline + Rust-orange dot). Recognizable at 16px and scalable to any size.
- `assets/brand/oxipod-horizontal.svg` — Minimal horizontal lockup with `oxipod` geometric wordmark.
- `assets/brand/oxipod-mono.svg` — Single-color `currentColor` icon mask for status bars, boot splash, and overlays.
- `assets/brand/oxipod-logo-showcase.jpg` — High-resolution minimalist brand presentation.
- `assets/brand/oxipod-ui-concept.jpg` — SteamOS-inspired unified Home + Quick Access overlay concept.

### Logo Anatomy
Only **two pure geometric primitives**:
1. **Pod Capsule**: Clean rounded pill outline (`#F4F4F5`), representing a sleek hardware pod/controller.
2. **Core Dot**: Single solid Rust-orange circle (`#F97316`) offset inside the capsule, suggesting an active power/thumbstick node.

---

## 3. Color Palette (Strict Dark-Only)

### Surfaces (Obsidian & Matte Black)

| Token | Hex | Usage |
| :--- | :--- | :--- |
| `bg.void` | `#050507` | Fullscreen OLED black canvas |
| `bg.base` | `#08080A` | Primary application backdrop |
| `bg.surface` | `#101014` | Cards, rows, game tiles, overlay base |
| `bg.elevated` | `#18181D` | Hovered/focused list rows and active surfaces |
| `bg.overlay` | `#0E0E11EB` | Smoked-glass Quick Access overlay (`92%` opacity) |

### Hairline Borders

| Token | Hex | Usage |
| :--- | :--- | :--- |
| `border.subtle` | `#222226` | Quiet panel separators and card edges |
| `border.strong` | `#32323A` | Secondary focused controls |

### Rust-Orange Accent (Restrained)

| Token | Hex | Usage |
| :--- | :--- | :--- |
| `accent.primary` | `#F97316` | Crisp `2px` focus border, active slider track, active dot |
| `accent.hover` | `#FB923C` | Subtle hover highlight |
| `accent.pressed` | `#EA580C` | Pressed state |
| `accent.subtle` | `#F973161F` | Soft `12%` tint for active pills or subtle highlights |

### Typography Colors

| Token | Hex | Usage |
| :--- | :--- | :--- |
| `text.primary` | `#F4F4F5` | Primary titles, focused items |
| `text.secondary` | `#A1A1AA` | Inactive tabs, metadata, controller hints |
| `text.muted` | `#71717A` | Subtle captions and telemetry labels |

### Semantic Status Tokens

| Token | Hex | Usage |
| :--- | :--- | :--- |
| `status.dev` | `#38BDF8` | Development Mode indicator (`oxipod-http` & overlay) |
| `status.success` | `#22C55E` | Connected network/BT, healthy service |
| `status.warning` | `#EAB308` | High temperature or low battery |
| `status.danger` | `#EF4444` | Destructive actions (Force Kill, Shutdown) |

---

## 4. Typography

- **UI / Display**: `Inter` (fallback: system sans-serif). Clean, neutral, high legibility from 10 feet away.
- **Monospace**: `JetBrains Mono` (fallback: system monospace). Used strictly for live telemetry (`CPU`, `RAM`, `Temp`), system paths, and Dev Mode service names.

| Token | Size | Weight | Usage |
| :--- | :---: | :---: | :--- |
| `type.hero` | `32px` | `600` | Highlighted game title on Home |
| `type.h1` | `22px` | `600` | Section headers |
| `type.h2` | `17px` | `500` | Top navigation (`Home`, `Library`, `Collections`) |
| `type.body` | `15px` | `500` | Overlay items, settings rows |
| `type.caption` | `13px` | `500` | Top status bar, bottom controller hints |
| `type.mono` | `13px` | `500` | Telemetry strip, service identifiers |

---

## 5. SteamOS-Inspired Unified UI/UX (`gpui`)

### 5.1 Unified Navigation (No Storefront Silos)
- **Top Bar (`52px`, airy and minimal)**:
  - Left: Subtle Search icon + clean text tabs: **`Home`**, **`Library`**, **`Collections`**.
  - Right: Minimal white status icons (Wi-Fi, Bluetooth, Battery/Power, Clock).
- **Home Screen**:
  - Full-bleed atmospheric artwork of the currently focused game, fading smoothly into `#08080A` at the bottom.
  - One unified horizontal **Recent** shelf mixing PC titles, Steam, Epic, and emulated console games seamlessly.
  - Focused tile uses a crisp `2px` `#F97316` border and subtle scale (`1.03`) — clean, sharp, never muddy or neon-heavy.
- **Unified Library**:
  - Shows **all games together** in a clean grid.
  - Optional lightweight filter drawer (Favorites, Installed, Recently Played, or user Collections) — never forced storefront silos.
- **Persistent Bottom Bar (`44px`)**:
  - Quiet SteamOS-style controller hints (`A Play`, `Y Search`, `Menu`, `Guide Quick Access`).

### 5.2 `oxipod-overlay` (SteamOS Quick Access Drawer)
- Slides in from the right edge (`360px` width, `#0E0E11EB` smoked dark glass, `1px` `#222226` left divider).
- Clean vertical list with generous whitespace:
  1. **Exit Game** (top focused item so exiting is always `Guide` -> `A`; clean dark surface row with crisp icon, never an ugly brown block).
  2. **Volume** and **Brightness** thin sliders with `#F97316` fill track.
  3. **Compact Telemetry Row** (`JetBrains Mono`): `CPU 14% · RAM 1.2 GB · 49°C`.
  4. **Wi-Fi** & **Bluetooth** minimal toggles and **Power Profile** selector.
  5. **Switch to Dev Mode** and **Power** (`Suspend`, `Reboot`, `Shutdown`) at the bottom.

### 5.3 `oxipod-http` Embedded Web UI
- Shares the exact same obsidian `#08080A` + `#101014` + `#F97316` palette and unified library view so remote control feels completely cohesive with the console UI.

---

## 6. GPUI Theme Constants

```rust
pub mod palette {
    pub const BG_VOID: u32 = 0x050507;
    pub const BG_BASE: u32 = 0x08080A;
    pub const BG_SURFACE: u32 = 0x101014;
    pub const BG_ELEVATED: u32 = 0x18181D;

    pub const BORDER_SUBTLE: u32 = 0x222226;
    pub const BORDER_STRONG: u32 = 0x32323A;

    pub const ACCENT_PRIMARY: u32 = 0xF97316;
    pub const ACCENT_HOVER: u32 = 0xFB923C;
    pub const ACCENT_PRESSED: u32 = 0xEA580C;

    pub const TEXT_PRIMARY: u32 = 0xF4F4F5;
    pub const TEXT_SECONDARY: u32 = 0xA1A1AA;
    pub const TEXT_MUTED: u32 = 0x71717A;

    pub const STATUS_DEV: u32 = 0x38BDF8;
    pub const STATUS_SUCCESS: u32 = 0x22C55E;
    pub const STATUS_WARNING: u32 = 0xEAB308;
    pub const STATUS_DANGER: u32 = 0xEF4444;
}

pub mod metrics {
    pub const SPACE_XS: f32 = 4.0;
    pub const SPACE_SM: f32 = 8.0;
    pub const SPACE_MD: f32 = 16.0;
    pub const SPACE_LG: f32 = 24.0;
    pub const SPACE_XL: f32 = 32.0;

    pub const RADIUS_SM: f32 = 6.0;
    pub const RADIUS_MD: f32 = 10.0;
    pub const RADIUS_LG: f32 = 14.0;

    pub const OVERLAY_WIDTH: f32 = 360.0;
    pub const TOP_BAR_HEIGHT: f32 = 52.0;
    pub const FOOTER_BAR_HEIGHT: f32 = 44.0;
}
```
