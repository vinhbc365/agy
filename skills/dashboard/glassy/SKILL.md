---
name: glassy
description: Warm Terracotta, Champagne & Coral Glassmorphism Dashboard UI template ("glassy", inspired by Glassy Dashboard V24). Features a floating frosted desktop shell over a warm blurred ambient backdrop, collapsible smoked-terracotta left sidebar with iridescent AI orb search (⌘K) and crisp solid-white active nav pill, coral-crimson Sprint hero with mixed sans + italic serif typography and 68% orbiting-avatar progress ring, interactive weekly calendar agenda, 4 animated hover-lifting StatsCards with sparklines (one highlighted in coral gradient), 3x2 frosted quick-action pills, dual-series Revenue area chart (3m/6m/12m) with jet-black CTAs, and Revenue by Channel donut chart. Use whenever the user asks to apply "glassy", "dashboard/glassy", or a warm editorial coral/champagne glassmorphism dashboard to a web app, React/Tailwind/Framer Motion app, or Google Apps Script UI.
---
# glassy — Warm Coral & Champagne Glassmorphism Dashboard Template

Use this skill to apply the **glassy** (Glassy Dashboard V24) design system: a floating frosted warm-champagne workspace paired with a **collapsible smoked-terracotta left sidebar**, **vibrant coral-crimson focal cards**, **jet-black primary CTAs**, and **mixed geometric sans + editorial italic serif typography**.

## Bundled Reference Template

Fetch the complete self-contained production reference file `assets/glassy.html` using `get_skill_resources` (`filenames: ["assets/glassy.html"]`) whenever you need exact CSS glass tokens, warm backdrop gradients, collapsible sidebar logic, orbiting-avatar progress ring, animated KPI count-ups, sparklines, or SVG Revenue/Donut charts.

## Core Design System Specifications

### 1. Color Palette & Glass Surface Tokens
- **Warm Architectural Ambient Backdrop:** Multi-radial warm taupe, champagne, terracotta, and ivory blur (`#cbb3a2`, `#e7d9cc`, `#d69878`, `#704234`).
- **Outer Workspace Shell (`.workspace-shell`):** Floating rounded container (`border-radius: 30px`), `rgba(246, 236, 227, 0.44)`, `backdrop-filter: blur(36px) saturate(165%)`, luminous `1px` white rim border `rgba(255, 255, 255, 0.62)`.
- **Smoked-Terracotta Sidebar (`.glass-sidebar`):** `linear-gradient(180deg, rgba(132,77,62,0.78), rgba(102,56,46,0.84), rgba(74,42,36,0.88))` with warm hairline border `rgba(255,236,225,0.24)`.
- **Frosted Champagne Cards (`.glass-card`):** `rgba(255, 249, 244, 0.68)`, `backdrop-filter: blur(26px) saturate(165%)`, `border-radius: 24px`, `1px solid rgba(255, 255, 255, 0.72)`, warm ambient shadow.
- **Coral-Crimson Focal Gradient (Hero Banner & Featured KPI):** `linear-gradient(135deg, #f06a4a 0%, #df412d 52%, #c72f25 100%)` with crisp white text.
- **High-Contrast Controls:** Jet-black primary CTA pills (`#161413` with white text) paired with frosted light secondary buttons and pure-white active sidebar pills.
- **Typography:** Clean geometric sans-serif (`SF Pro Display`, `Inter`, system-ui) with tabular numbers (`font-variant-numeric: tabular-nums`), accented by an **editorial italic serif** (`Georgia` / `Instrument Serif`) on key hero emphasis words.

### 2. Collapsible Left Sidebar (`232px` ↔ `72px` Icon Rail)
- Circular white `<` collapse toggle overlapping the upper-right edge (`top: 22px; right: -13px`).
- **Header:** Crisp white rounded-square brand mark (`//`) + workspace title & subtitle.
- **AI Command Search Pill (`⌘K`):** Translucent pill input featuring a glowing iridescent purple/cyan orb icon on the left and a `⌘K` keycap on the right; dynamically adapts placeholder per active tab.
- **Grouped Navigation:** `MAIN` (`Dashboard` active solid-white pill, `Analytics` with orange dot, `Team`, `Schedule`), `WORKSPACE` (`Media`, `Inbox` coral badge, `Activity`), `SYSTEM` (`Settings`, `Notifications` coral badge).
- **Footer:** Compact user avatar + studio name & email.

### 3. Main Bento Dashboard Architecture
1. **Top Greeting Bar:** Personalized greeting + date/attention subtitle (left); frosted `"Activity log"` + solid jet-black `"＋ Invite a member"` CTAs (right).
2. **Row 1 (2-Column Bento, `1.95fr : 1fr`):**
   - **Coral Sprint Hero Card:** Live status pill, editorial mixed-font headline, subtitle, 3 divider-separated inline metrics, solid-white + ghost-white action buttons, and an animated **SVG circular progress ring (`68% shipped`) ringed by 4 orbiting circular teammate avatars**.
   - **Frosted Calendar & Agenda Card:** Giant coral date numeral, interactive 7-day weekday strip (active day highlighted in a tall coral pill), and stacked frosted event cards with `"Next"` badge.
3. **Row 2 (4-Column `StatsCard` KPI Grid):**
   - Each card has hover lift (`translateY(-5px)` / Framer Motion `whileHover={{ y: -5 }}`), animated numeric count-up, top-left icon badge, top-right trend pill, bold tabular metric, subtitle, and bottom-right SVG sparkline.
   - Make 1 key metric card (e.g., *Revenue this month*) a **coral-red gradient highlight card** with white text and white sparkline to balance the visual hierarchy.
4. **Row 3 (3×2 Quick-Action Frosted Pills):** 6 compact one-click workflow shortcuts with rounded icon chips.
5. **Row 4 (Charts Row, `1.85fr : 1fr`):**
   - **Revenue Dual-Series Area/Line Chart:** Coral revenue area + dashed taupe cost line, segmented range selector (`3 months` | `6 months` active black pill | `12 months`), and black `"＋ Record a deal"` button.
   - **Revenue by Channel Donut Chart:** Multi-segment SVG donut centered on total KPI with a 2×2 frosted channel breakdown grid.

### 4. React / Framer Motion Adaptation Notes
When building in React + Tailwind CSS (matching the original showcase stack):
- Use `framer-motion` `<motion.div whileHover={{ y: -5 }} className="glass-card p-6 rounded-2xl">` for `StatsCard` lift physics and animated tab transitions.
- Use `lucide-react` icons (`ShoppingBag`, `Users`, `DollarSign`, `ArrowUpRight`, etc.) in place of inline emoji/SVGs.
- For Google Apps Script or zero-dependency HTML, reuse the pure self-contained CSS + SVG from `assets/glassy.html` directly.

## Workflow When Applying to a New Project

1. Read `assets/glassy.html` via `get_skill_resources` to reuse exact terracotta/champagne/coral tokens, sidebar collapse/search shortcuts, progress ring, and chart markup.
2. Map the target application's real pages into the 3 sidebar groups, KPIs into the 4 `StatsCard` slots (keeping 1 coral focal card), and domain actions into the 3×2 quick-action grid.
3. Preserve existing backend/API contracts (`google.script.run`, REST, Firebase) and wire real data into the animated counters, calendar agenda, and charts.
4. Verify contrast, tabular alignment, sidebar collapse state, and responsive stacking (`<= 1120px`, `<= 820px`, `<= 520px`) before finishing.
