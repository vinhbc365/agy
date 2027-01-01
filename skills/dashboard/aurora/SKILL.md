---
name: aurora
description: Aurora Analytics Glass Dashboard UI template ("aurora") combining Dark Glass (default) / Apple Light Glass toggle, Floating Glass Left Sidebar (collapsible 72px capsule rail, gliding glass pill, ⌘K quick search, collapsible category filter trees), slim top header, 5-column KPI row, 3 interactive horizontal bar charts, and lazy-load customer table. Use this skill whenever the user asks to apply "aurora" or build an analytics/statistics dashboard with floating glass sidebar, aurora glows, cross-filtering charts, and expandable data table.
---
# aurora — Aurora Analytics Glass Dashboard Template

Use this skill to apply the **aurora** analytics dashboard design system: **Dark Glass default** (with diffused emerald/cyan/amber aurora glows) + **Apple Light Glass toggle**, paired with a **Floating Glass Left Sidebar** and cross-filtering analytics panels.

## Bundled Reference Template

Fetch the complete production reference file `assets/aurora.html` using `get_skill_resources` (`filenames: ["assets/aurora.html"]`) whenever you need exact CSS variables, sidebar collapse/glide logic, chart rendering, or responsive mobile chrome.

## Core Design System Specifications

### 1. Theme Tokens (Default: Dark Glass, Toggleable: Apple Light Glass)
- **Default on first load (Dark Glass):**
  - Page background: `#060918` with ambient blurred aurora blobs (`emerald #10b981`, `blue #3b82f6`, `amber #f59e0b`).
  - Glass surfaces: `rgba(255, 255, 255, 0.055)` (sidebar `rgba(15, 22, 45, 0.72)`), `backdrop-filter: saturate(190%) blur(28px)`, `1px` translucent border `rgba(255, 255, 255, 0.12)`.
  - Accent series colors: Lime `#a3e635`, Cyan `#38bdf8`, Amber `#fbbf24`, Emerald `#34d399`.
  - Text hierarchy: `#f8fafc` (primary), `#cbd5e1` (secondary), `#94a3b8` (muted); tabular monospace figures (`font-variant-numeric: tabular-nums`).
- **Apple Light Glass (`body.light-mode`):**
  - Page background: `#f5f6fa` with soft pastel glows (`#34d399`, `#38bdf8`, `#a78bfa`).
  - Glass surfaces: `rgba(255, 255, 255, 0.64)` (sidebar `0.72`), white specular border `rgba(255, 255, 255, 0.88)`.
  - High-contrast text: `#1d1d1f`, `#424245`, `#6e6e73`.
  - Calibrated light accents: Lime `#4d9e0f`, Blue `#0071e3`, Amber `#c96400`, Green `#248a3d`.

### 2. Floating Glass Left Sidebar (Desktop `> 900px`)
- **Container (`.glass-sidebar`):** `position: sticky; top: 16px; height: calc(100vh - 32px); width: 266px; border-radius: 26px;`.
- **Collapse toggle (`.sb-collapse-btn`):** `26px` circular white button overlapping upper-right edge; toggles `.collapsed` into a **`72px` capsule rail** (`border-radius: 36px`) with centered icon targets and hover tooltips (`[data-tip]:hover::after`).
- **Sections (Top → Bottom):**
  1. **Brand Header:** Gradient circular emblem (rotates on theme toggle) + app title & subtitle.
  2. **Search Pill (`⌘K` / `Ctrl+K`):** Expands sidebar if collapsed, focuses input, and filters dashboard/table live.
  3. **Scrollable Primary Nav + Gliding Glass Pill (`.sb-glide`):** Smoothly glides to hovered/active item with count pills and alert badges.
  4. **Collapsible Category Filter Trees (`.tree-group` / `.tree-list`):** Vertical connector line + colored status dots for one-click cross-filtering (e.g., Provinces, Products, Servers).
  5. **Footer:** Light/Dark toggle switch (`.sb-switch`) + compact user profile card.

### 3. Analytics Workspace Layout
- **Slim Top Header Bar:** App title, live status/record badge, concise subtitle, refresh & theme actions (no cluttered horizontal filter bar).
- **Active Filter Chips:** Shown dynamically only when at least one filter/search is active, with one-click *Xóa tất cả*.
- **5-Column KPI Grid:** Responsive `grid-cols-2 sm:grid-cols-3 lg:grid-cols-5`; primary KPI highlighted with lime border/text.
- **3 Interactive Horizontal Bar Charts (`xl:grid-cols-3`):**
  - Click any bar to cross-filter KPIs, chips, and data table.
  - Supports segmented mode toggle on the middle chart (e.g., *Sản phẩm / Máy chủ*).
  - Ranked Top-N card on the right with amber bars.
- **Collapsible / Lazy-Load Data Table:** Collapsed by default into a compact status bar with toggle button; auto-expands when searching, filtering, or clicking a chart bar.

### 4. Mobile Adaptation (`<= 900px`)
- Hides `.glass-sidebar`; shows sticky frosted `.mobile-topbar` and fixed `.bottom-nav`.
- Table scrolls horizontally cleanly inside `.overflow-x-auto`.

## Workflow When Applying to a New Project

1. Read `assets/aurora.html` via `get_skill_resources` to reuse exact CSS tokens, sidebar collapse/glide scripts, chart cross-filtering, and responsive rules.
2. Map the target app's dimensions into the sidebar filter trees, KPI cards, 3 horizontal bar charts, and table columns.
3. Wire live backend/API/Google Apps Script data while keeping Light/Dark contrast and tabular number formatting intact.
4. Verify JS syntax, responsive breakpoints (`> 900px` and `<= 900px`), and cross-filter reset behavior.
