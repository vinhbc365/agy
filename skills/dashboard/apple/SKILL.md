---
name: apple
description: Apple Liquid Glass Dashboard UI template ("apple", Apple Light Glass default + Dark Glass toggle). Features a floating translucent specular glass workspace over subtle pastel/aurora ambient mesh glows, a collapsible Floating Glass Left Sidebar (262px <-> 72px vertical glass capsule rail with hover tooltips, gliding liquid-glass active pill, ⌘K search, collapsible status filter tree, Apple Light/Dark pill switch, and mobile slide-out drawer), concentric goal progress rings + 2x2 KPI bento, interactive time-range combo chart (7d/30d/Quarter), breakdown donut chart, and live-filterable glass data table. Use whenever the user asks to apply "apple", "dashboard/apple", or an Apple Liquid Glass dashboard design system to a web app, admin dashboard, or Google Apps Script UI.
---
# apple — Apple Liquid Glass Dashboard Template

Use this skill to apply the **apple** (**Apple Light Glass default + Dark Glass toggle**) dashboard design system with a **Floating Liquid Glass Left Sidebar** (collapsible to a `72px` vertical glass capsule rail), gliding glass navigation pill, concentric goal rings, 2×2 KPI bento, interactive charts, and live-filterable glass data table.

## Bundled Reference Template

Fetch the complete self-contained production reference file `assets/apple.html` using `get_skill_resources` (`filenames: ["assets/apple.html"]`) whenever you need exact CSS specular glass tokens, collapsible sidebar capsule rules, gliding pill JS, concentric ring SVG, combo chart, or mobile slide-out drawer behavior.

## Core Design System Specifications

### 1. Theme Tokens (Default: Apple Light Glass, Toggleable: Dark Glass)
- **Apple Light Glass (default):**
  - Canvas background: `#f3f5fa` with soft pastel blurred ambient orbs (`sky #38bdf8`, `violet #a78bfa`, `mint #34d399`, subtle rose `#fb7185`).
  - Specular glass surfaces: `rgba(255, 255, 255, 0.66)` (sidebar `0.76`), `backdrop-filter: saturate(200%) blur(32px)`, bright `1px` rim border `rgba(255, 255, 255, 0.9)`, soft layered shadow + top inset `1px` white highlight.
  - Typography: `-apple-system, BlinkMacSystemFont, "SF Pro Display", "SF Pro Text", "Inter", system-ui, sans-serif`; tabular monospace figures (`font-variant-numeric: tabular-nums`) for KPIs, codes, and percentages.
  - Text hierarchy: `#1d1d1f` (primary), `#424245` (secondary), `#6e6e73` (muted).
  - Apple system accents: Blue `#0071e3`, Green `#248a3d`, Indigo `#5856d6`, Purple `#8944ab`, Orange `#c93400`, Red `#d70015`.
- **Dark Glass (`body.dark-mode`):**
  - Canvas background: `#070b14` with luminous dark aurora orbs.
  - Frosted dark glass: `rgba(255, 255, 255, 0.065)` (sidebar `rgba(17, 24, 42, 0.72)`), crisp translucent border `rgba(255, 255, 255, 0.14)`, high-contrast text `#f5f5f7` / `#cbd5e1` / `#8e9aaf`, calibrated bright Apple dark accents (`#2997ff`, `#30d158`, `#7d7aff`, `#ff9f0a`, `#ff453a`).

### 2. Floating Liquid Glass Left Sidebar (Visible `> 560px`, Slide-Out Drawer `<= 560px`)
- **Desktop (`> 960px`):** Sticky floating container (`width: 262px; height: calc(100vh - 32px); border-radius: 28px;`).
- **Medium / Split-pane (`561px–960px`):** Stays visible at a sleek `214px` width (collapses to `68px`).
- **Capsule Collapse Toggle (`.sb-collapse-btn`):** Circular white `26px` button on the right edge morphs smoothly (`0.34s cubic-bezier(.22, 1, .36, 1)`) into a **`72px` vertical glass capsule rail** (`border-radius: 36px`) with centered `46px` hit targets and floating frosted hover tooltips (`[data-tip]:hover::after`).
- **Internal Sections:**
  1. **Brand Header:** Squircle multicolor gradient emblem (spins gently on Light/Dark toggle) + brand title & subtitle.
  2. **Search Pill (`⌘K` / `Ctrl+K`):** Expands sidebar if collapsed, focuses input, and filters the data table live.
  3. **Gliding Liquid Glass Nav Pill (`.sb-glide`):** Luminous pill gliding smoothly behind nav items on hover (`translateY(el.offsetTop)`) and returning to `.nav-item.active` on mouseleave; includes count pills and red alert badge.
  4. **Collapsible Category Filter Tree:** Indented `1px` vertical connector line with colored status dots for one-click filtering.
  5. **Footer:** Apple pill toggle switch (`.apple-switch`) for Light/Dark Glass + compact user profile pill.
- **Narrow Mobile (`<= 560px`):** Sticky `.mobile-topbar` with `☰` button to slide out the glass left sidebar drawer over a blurred backdrop + fixed frosted `.bottom-nav`.

### 3. Main Dashboard Bento & Analytics
- **Top Bar:** Dynamic page title + subtitle, segmented time-range control (`7 ngày` | `30 ngày` | `Quý này`), quick Light/Dark toggle, and solid Apple Blue (`#0071e3`) pill primary CTA.
- **Row 1 (Hero Bento):** Concentric Apple-style dual progress rings (`84%` / `93%`) paired with a 2×2 hover-lifting glass KPI grid that updates dynamically per time range.
- **Row 2 (Analytics):** Smooth SVG area + translucent bar combo chart paired with a multi-segment breakdown donut chart.
- **Row 3 (Glass Data Table):** Live-filtered by both the sidebar `⌘K` search input and the sidebar status filter tree, with one-click filter reset and Apple-tinted status pills.

## Workflow When Applying to a New Project

1. Read `assets/apple.html` via `get_skill_resources` to reuse exact Apple Light/Dark Glass variables, sidebar capsule & gliding pill JS, concentric ring SVG, and slide-out mobile drawer rules.
2. Map the target app's navigation pages, quick-search target, status/category filter tree, KPI cards, charts, and data table columns into the template.
3. Preserve all existing backend/API contracts (`google.script.run`, REST, Firebase) and wire real data into range switches, charts, and filters.
4. Verify contrast in both Apple Light Glass and Dark Glass modes, JS syntax, and responsive behavior across desktop, split-pane (`561px–960px`), and mobile (`<= 560px`).
