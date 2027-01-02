---
name: google
description: Google Material Design 3 (Material You / Google Workspace & Gemini style) Dashboard UI template ("google", also matches "material3", "material-you", "google-workspace"). Features crisp tonal surface elevation (Light #f0f4f9 + #ffffff rounded sheet default, Dark Gemini #131314 + #1b1c1d toggle), collapsible left M3 Navigation Rail/Drawer with iconic Extended FAB (+ Tạo mới), Google pill search bar (/ shortcut), Gemini AI insight banner, M3 Segmented Buttons with checkmark, 4 tonal KPI cards in Google 4-color palette, interactive dual-series chart, 4-color category breakdown bar, and live-filterable M3 Filter Chips + data table. Use whenever the user asks to apply "google", "dashboard/google", or a Google Material Design 3 / Workspace dashboard to a web app, admin console, or Google Apps Script UI.
---
# google — Google Material Design 3 (Material You / Workspace) Dashboard Template

Use this skill to apply the **google** (**Material Design 3 / Google Workspace & Gemini**) design system: crisp tonal elevation (no heavy blur), rounded content sheet inside a cool-tinted app shell, collapsible **M3 Navigation Rail** with **Extended FAB**, centered **Google pill search bar**, **Gemini AI insight banner**, and the authentic Google 4-color semantic palette.

## Bundled Reference Template

Fetch the complete self-contained production reference file `assets/google.html` using `get_skill_resources` (`filenames: ["assets/google.html"]`) whenever you need exact Material 3 tonal CSS tokens, Light/Dark Gemini variables, collapsible M3 Navigation Rail + Extended FAB markup, Segmented Buttons with checkmarks, SVG dual-series chart, or live Filter Chips + table JS.

## Core Design System Specifications

### 1. Theme Tokens (Default: Material 3 Light, Toggleable: Gemini Dark)
- **Light Theme (Default — Google Workspace / Drive / Cloud):**
  - App bar & Navigation rail canvas: `#f0f4f9` (M3 Surface Container Low).
  - Main rounded workspace sheet: `#ffffff` (`border-radius: 24px`, subtle `1px solid #e8edf4`).
  - Tonal cards: `#f8fafd`; Outlined cards: `#ffffff` (`1px solid #dde3ea`).
  - Search pill surface: `#e9eef6` (elevates to `#ffffff` + soft shadow on focus).
  - Primary & containers: Primary `#0b57d0`, Active nav pill `#d3e3fd` (`#041e49` text), Extended FAB `#c2e7ff` (`#001d35` text).
  - Google 4-color semantic accents: Blue `#1a73e8` (`#e8f0fe`), Green `#188038` (`#e6f4ea`), Amber `#e37400` (`#fef7e0`), Red `#d93025` (`#fce8e6`).
- **Dark Theme (`body.dark-mode` — Gemini / Workspace Dark):**
  - Canvas `#131314`, Sheet `#1b1c1d`, Tonal card `#222326`, Search pill `#282a2c`, Outline `#333538`.
  - Primary `#a8c7fa`, Active pill & FAB `#004a77` (`#c2e7ff` text), High-contrast dark ink `#e3e3e3` / `#c4c7c5` / `#8e918f`.
- **Typography:** `"Google Sans", "Product Sans", "Roboto", -apple-system, BlinkMacSystemFont, system-ui, sans-serif`; `"Roboto Mono"` with tabular figures for metrics, IDs, and latencies.

### 2. Google Workspace Shell & Collapsible M3 Navigation Rail
- **Top App Bar (`64px`, sticky):** Left hamburger rail toggle + 4-color Google geometric brand mark + centered **Google Pill Search Bar** (`/` keyboard shortcut to focus and live-filter the table) + right Light/Dark toggle icon & circular user avatar.
- **Left M3 Navigation Drawer / Rail (`244px` ↔ `72px`):**
  - Visible down to `561px` (`204px` on medium/split-pane widths); converts into a slide-out drawer with backdrop on narrow mobile (`<= 560px`).
  - **Extended FAB (`＋ Tạo mới`):** `56px`-tall rounded-`16px` tonal blue button (`#c2e7ff`), morphing cleanly into a `56×56` icon FAB when collapsed.
  - **M3 Pill Nav Items:** Full-pill hover/active highlight (`#d3e3fd` / `#004a77`) with red alert badge.
  - **4-Color Label Filters:** Clean category filters with Google 4-color dots (no storage quota widget in sidebar).

### 3. Main Rounded Sheet & Bento Components
1. **Sheet Header + M3 Segmented Buttons:** Clean title/subtitle paired with a bordered pill segmented control (`7 ngày` | `✓ 30 ngày` | `Quý này`) that dynamically toggles the leading `✓` checkmark and updates KPIs + chart data.
2. **Gemini AI Insight Banner:** Subtle blue-violet-coral gradient card (`--gemini-bg`) with 4-point Gemini sparkle icon, concise summary text, and tonal pill action button.
3. **4-Column M3 Tonal KPI Grid:** Rounded-`20px` tonal cards with tinted `38px` icon badges (Blue / Green / Amber / Red), trend chips, and tabular numbers.
4. **Charts Row (`1.65fr : 1fr`):**
   - Outlined dual-series SVG chart (solid Google Blue primary line + area fill, dashed Google Green secondary series).
   - Category Breakdown card with a 4-color segmented horizontal ratio bar and aligned percentage list.
5. **M3 Filter Chips + Outlined Data Table:** Interactive rounded-`8px` filter chips (showing `✓` when active) synced with the sidebar labels and top search pill, driving a clean bordered data table.

## Workflow When Applying to a New Project

1. Read `assets/google.html` via `get_skill_resources` to reuse exact Material 3 Light/Dark variables, Navigation Rail + Extended FAB styles, Segmented Buttons, Gemini banner, and table filter logic.
2. Map the target app's pages, primary create action (FAB), label filters, KPI metrics, charts, and resource table columns into the M3 layout.
3. Preserve all existing backend/API contracts (`google.script.run`, REST, Firebase) while replacing placeholder metrics/rows with live data.
4. Verify contrast in both Light and Dark Gemini modes, keyboard shortcut (`/`), JS syntax, and responsive behavior across desktop, split-pane (`561px–940px`), and mobile (`<= 560px`).
