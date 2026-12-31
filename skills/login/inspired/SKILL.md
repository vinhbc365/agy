---
name: inspired
description: Glass-Inspired Login Page UI template ("inspired", also matches "glass-inspired", "inspried") featuring a centered floating Liquid Glass authentication card over a scenic misty mountain-lake backdrop, Light/Dark Glass toggle, draggable Sign in / Create account segmented glass pill, pill-shaped inputs with clear/eye buttons, Password strength meter, Enterprise SSO switch, morphing split CTA button (Sign in + arrow -> Signing in... spinner), radial liquid-glass ripple transition, OAuth buttons (GitHub & Google), and post-login confirmation screen. Use this skill whenever the user asks to apply "inspired", "login/inspired", or a Glass-Inspired Liquid Glass login/authentication page to a web app, React/Tailwind app, or Google Apps Script UI.
---
# inspired — Glass-Inspired Liquid Glass Login Page Template

Use this skill to build a **Glass-Inspired Liquid Glass authentication page** with a centered floating frosted card, dual **Dark Dusk / Light Misty Glass** themes, draggable segmented pill tabs, morphing split submit CTA, and a radial liquid-glass ripple authentication transition.

## Bundled Reference Template

Fetch the complete self-contained production reference file `assets/inspired.html` using `get_skill_resources` (`filenames: ["assets/inspired.html"]`) whenever you need exact CSS tokens, SVG scenic backdrop, draggable pill tab physics, morphing CTA transitions, or canvas radial ripple wave code.

## Core Design System Specifications

### 1. Full-Bleed Scenic Backdrop + Dual Glass Themes
- **Dark Glass (default — Dusk Mountain & Lake):**
  - Deep dusk slate backdrop (`#0d1520` / `#1e2a38` / `#2c3a49`) with misty layered mountains, lake reflection, and subtle foreground glass balcony railing.
  - Card fill: `linear-gradient(155deg, rgba(20, 29, 43, 0.56), rgba(14, 21, 33, 0.42))`, `backdrop-filter: blur(28px) saturate(185%)`, rim-lit `1px` border `rgba(255, 255, 255, 0.22)` + top specular sheen `inset 0 1px 0 rgba(255, 255, 255, 0.34)`.
  - High-contrast text: `#f8fafc` (primary), `rgba(226, 232, 240, 0.78)` (secondary), `rgba(148, 163, 184, 0.72)` (muted).
- **Light Glass (`body.light-mode` — Misty Overcast Mountain & Lake):**
  - Soft misty sky & mountain backdrop (`#c9d7e3` / `#e3ebf2` / `#9cb2c5`).
  - Frosted white card: `rgba(255, 255, 255, 0.48)`, bright specular border `rgba(255, 255, 255, 0.78)`, crisp slate text `#0f172a`.
- **Theme Toggle:** Circular frosted glass button (`34px`) at top-right of the card (moon ↔ sun icon) that cross-fades both the backdrop and glass tokens smoothly.

### 2. Centered Floating Glass Card Structure (`max-width: 406px`, `border-radius: 28px`)
1. **Header Row:**
   - Left: Circular gradient brand emblem (`32px`, sky-to-blue `#38bdf8 → #2563eb` with soft glow) + brand name.
   - Right: Circular Light/Dark glass theme toggle button.
2. **Title & Subtitle:** Centered heading (`Welcome back` / `Create account`) + concise subtitle.
3. **Draggable Liquid-Glass Segmented Tabs (`.tabs-track` + `.tab-capsule`):**
   - Pill track (`Sign in` | `Create account`) with an elevated frosted capsule that responds to **both click and pointer-drag gestures** (`pointerdown`/`pointermove`/`pointerup`).
4. **Pill-Shaped Form Controls (`border-radius: 999px`):**
   - **Email / Username row:** Pill-shaped translucent input paired side-by-side with a separate `40px` circular frosted `×` clear button.
   - **Password row:** Split header (`Password` label left, `Forgot password?` link right) + pill input with inline eye-icon visibility toggle.
   - **Create Account expansion:** Smoothly reveals a 4-segment **Password strength** meter (`Weak` / `Fair` / `Good` / `Strong`) + **Confirm password** pill input.
5. **Options Row:**
   - Left: Custom rounded blue checkbox (`Remember me`).
   - Right: Pill toggle switch (`Enterprise SSO`) that collapses the password block and switches the CTA to SSO mode when enabled.
6. **Morphing Split Primary CTA (`.cta-row`):**
   - Idle state: Luminous white pill button (`Sign in`) paired beside a separate circular `→` arrow button (`44px`).
   - Submitting state (`.loading`): The arrow collapses smoothly into the pill as it widens into `"Signing in..."` with a circular spinner.
7. **OAuth Footer:** Hairline divider (`or continue with`) + 2-column frosted glass pill buttons (`GitHub` | `Google`) — omit or customize for internal/Apps Script apps that use username/password only.
8. **Cinematic Radial Liquid-Glass Ripple + Success State:**
   - Full-viewport `<canvas>` concentric refraction wave radiating from screen center on authentication, transitioning into a `"You're signed in"` confirmation card (or into the authenticated dashboard).

## Workflow When Applying to a New Project

1. Read `assets/inspired.html` via `get_skill_resources` for exact CSS variables, glass rim borders, draggable pill tabs, morphing CTA, and ripple wave animation.
2. Customize brand emblem/name, copy/language (e.g., Vietnamese labels for internal tools), and optional sections (hide `Create account` tab or OAuth buttons if the target app is login-only, such as Google Apps Script dashboards).
3. Wire the form submit handler to the project's real authentication backend (e.g., `google.script.run`, Firebase Auth, or REST API) while preserving loading states, error feedback, and the radial ripple transition into the main app.
4. Verify contrast in both Dark Dusk and Light Misty modes, keyboard accessibility, and mobile responsiveness (`<= 440px`).
