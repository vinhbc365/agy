---
name: Index-temp1.html
description: Apple Liquid Glass + Floating Glass Left Sidebar UI template ("Index-temp1.html"). Use this skill whenever the user asks to apply "Index-temp1.html", "index-temp1", or the Apple Light Glass / Dark Glass Floating Sidebar dashboard design system to a web app, Google Apps Script UI, admin dashboard, or landing page.
---
# Index-temp1.html — Apple Liquid Glass & Floating Glass Sidebar Template

Use this skill to apply the verified **Apple Liquid Glass (Apple Light Glass default + Dark Glass toggle)** design system with a **Floating Glass Left Sidebar** to any web app, dashboard, or Google Apps Script project.

## Bundled Reference Template

Fetch the complete production reference file `assets/Index-temp1.html` using `get_skill_resources` (`filenames: ["assets/Index-temp1.html"]`) whenever you need exact CSS rules, markup structure, or JavaScript interaction helpers.

## Core Design System Specifications

### 1. Theme Tokens (Default: Apple Light Glass, Toggleable: Dark Glass)
- **Default on first load:** Add `light-mode` class on `<body>` unless `localStorage.getItem('<app>_theme') === 'dark'`.
- **Apple Light Glass (`body.light-mode`):**
  - Page background: `#f5f6fa` with ambient blurred pastel radial glows (`sky #38bdf8`, `violet #a78bfa`, `emerald #34d399`).
  - Glass cards/surfaces: `rgba(255, 255, 255, 0.64)` (sidebar `0.62`), `backdrop-filter: saturate(190%) blur(30px)`, `1px` specular white border `rgba(255, 255, 255, 0.88)`, multi-layer ambient shadow + top inset `1px` white highlight.
  - Typography: `-apple-system, BlinkMacSystemFont, 'SF Pro Display', 'SF Pro Text', 'Inter', system-ui, sans-serif`; numbers/IDs use `'JetBrains Mono', monospace` with tabular figures.
  - Text hierarchy: `#1d1d1f` (primary), `#424245` (secondary), `#6e6e73` (muted).
  - Apple System Colors: Green `#248a3d`, Blue `#0071e3`, Red `#d70015`, Purple `#8944ab`, Orange `#c93400`.
- **Dark Glass (`:root` default CSS variables):**
  - Page background: `#060918` with ambient aurora glows (`emerald`, `indigo`, `cyan`).
  - Glass surfaces: `rgba(255, 255, 255, 0.06)`, solid fallback `#0f162d`, crisp translucent borders `rgba(255, 255, 255, 0.12–0.18)`.
  - High-contrast text: `#f8fafc`, `#cbd5e1`, `#94a3b8`.
- **Dialog/Modal Sync:** Update modal/SweetAlert2 colors dynamically inside `updateThemeIcon()` whenever the user toggles Light/Dark mode.

### 2. Floating Glass Left Sidebar (Desktop `> 900px`)
- **Shell layout (`.app-shell`):** Flex row with `padding: 16px`, `gap: 20px`, `max-width: 1600px`, `margin: 0 auto`.
- **Sidebar container (`.glass-sidebar`):** `position: sticky; top: 16px; height: calc(100vh - 32px); width: 266px; border-radius: 26px;`.
- **Collapse toggle (`.sb-collapse-btn`):** `26px` circular white button overlapping the upper-right edge (`top: 22px; right: -13px`). Clicking toggles `.collapsed`:
  - Morphs smoothly (`0.32s cubic-bezier(.22, 1, .36, 1)`) into a **vertical glass capsule rail** (`width: 72px; border-radius: 36px;`).
  - Hides labels/trees/switch and centers icons in `46px` circular hit targets.
  - Shows floating frosted tooltips via `[data-tip]:hover::after`.
  - Persists collapsed state in `localStorage`.
- **Internal Sections (Top → Bottom):**
  1. **Brand Header (`.sb-header`):** Circular logo emblem (`.sb-logo`) with multicolor gradient icon that rotates & glows (`.spin-glow`) on Night Mode toggle + Bold/Light brand title + subtitle.
  2. **Search Pill (`.sb-search`):** Frosted input pill with `⌘K` keycap chip; bind global `Cmd+K` / `Ctrl+K` shortcut to expand sidebar (if collapsed) and focus search.
  3. **Scrollable Navigation (`.sb-scroll`) + Gliding Glass Pill (`.sb-glide`):**
     - Grouped sections (`CHÍNH`, `DANH MỤC` or domain-appropriate uppercase labels).
     - `.sb-glide`: luminous pill (`border-radius: 999px`) positioned behind items via `transform: translateY(el.offsetTop)` that glides smoothly on item hover and settles back onto the active `.nav-item.active` on mouseleave.
     - Pill count badges (`.sb-pill-count`) and red alert badges (`.sb-pill-alert`).
  4. **Collapsible Tree Menu (`.sb-tree-list`):** Indented with a thin `1px` vertical connector line and colored status/category dots (`.sb-tree-dot`) for one-click category filtering.
  5. **Footer (`.sb-footer`):** Apple-style pill toggle switch (`.sb-switch`) for Night Mode + compact User Profile card (avatar, name, role subtitle, logout button).

### 3. Dashboard Content & Responsive Mobile (`<= 900px`)
- **Hero & KPI Cards:** Optional SVG Goal/Progress Ring Hero card paired with a 2×2 glass KPI grid, side-by-side analytics panels (Donut chart + Bar chart), and glass data tables.
- **Mobile Adaptation (`<= 900px`):**
  - Hide `.glass-sidebar`; show slim sticky `.mobile-topbar` (brand + theme toggle + refresh + alerts + logout) and fixed frosted `.bottom-nav`.
  - Collapse data tables into stacked mobile glass cards (`<= 800px`).

## Workflow When Applying to a New Project

1. Read `assets/Index-temp1.html` via `get_skill_resources` to reuse the exact CSS variables, `.glass-sidebar` rules, gliding pill logic, and modal styling.
2. Map the target project's navigation pages, quick-search target, category tree (e.g., banks, projects, departments, or tags), KPIs, and charts into the template structure.
3. Preserve all existing backend/API contracts and DOM IDs of the target project (or create clean new ones for greenfield apps).
4. Verify JS syntax, DOM ID integrity, and both **Apple Light Glass** and **Dark Glass** contrast before finishing.