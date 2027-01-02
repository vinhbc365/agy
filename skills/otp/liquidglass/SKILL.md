---
name: liquidglass
description: Minimalist Liquid Glass OTP Input UI template ("liquidglass", "otp/liquidglass", inspired by Coding Stella's Liquid Glass OTP Input "Type · melt · verify"). Features a 6-digit boxless dark-obsidian OTP interface powered by custom Spring physics and a WebGL GLSL Signed Distance Field (SDF) metaball shader (with automatic Canvas 2D fallback): idle champagne-gold glowing pinpoints, a focused hollow liquid-glass orb with specular rim, entered digits whose slots melt horizontally into one continuous glowing liquid-glass thread, and auto-verification on the 6th digit (crimson bloom + shake + "Incorrect code" + auto-reset on mismatch; inward morph into a translucent champagne-gold glass medallion with animated checkmark + "Verified" on success). Use whenever the user asks to apply "liquidglass", "skills/otp/liquidglass", or a liquid-glass / melting-thread 6-digit OTP verification screen.
---
# liquidglass — Liquid Glass OTP Input (`Type · melt · verify`)

Use this skill to build a **minimalist, boxless 6-digit Liquid Glass OTP verification UI** driven by **Spring physics** and **GLSL SDF liquid-glass melting** (with automatic Canvas 2D fallback) — zero external dependencies, ready for vanilla HTML/JS, React/Vite, or Google Apps Script.

## Bundled Reference Template

Fetch the complete self-contained production reference file `assets/liquidglass.html` using `get_skill_resources` (`filenames: ["assets/liquidglass.html"]`) whenever you need the exact `Spring` physics class, GLSL SDF `smin` metaball shader, Canvas 2D fallback renderer, accessible hidden numeric `<input>`, or state choreography.

## Core Design System Specifications

### 1. Backdrop & Atmosphere (Dark Obsidian Minimalism)
- **Canvas:** Deep obsidian `#07080d` over a subtle `36px` micro-grid (`rgba(255, 255, 255, 0.025)`).
- **No boxed input borders or inner card chrome:** The 6 digit positions float directly in generous negative space.
- **Reactive Radial Ambient Bloom:**
  - Idle / Typing / Verified: Warm champagne-gold luminescence (`#d4b475`–`#f3d999`).
  - Error: Wide crimson rose-red radial bloom (`#ef4444`–`#f87171`).

### 2. Spring-Physics & GLSL SDF Slot States (`6` Digits)
- **Spring Integrator:** Every visual parameter (`slotScale[0..5]`, `slotFocus[0..5]`, `threadEnd`, `threadAlpha`, `medallionR`, `errorMix`, `shakeX`) is integrated each frame via `velocity += (stiffness * (target - value) - damping * velocity) * dt`.
- **Empty / Idle:** Tiny champagne-gold pinpoint dots (`~2.3px`) with soft radial halos.
- **Focused (Next Digit):** Expands smoothly into a hollow dark translucent glass orb (`~9px`) with a crisp silver-white specular rim border and top-edge highlight.
- **Filled (Melting Thread):** Crisp light-weight off-white digits (`34px`, `font-weight: 300`, `tabular-nums`) float above a **single continuous glowing liquid-glass thread** formed by SDF capsule + `smin` metaball merging across all entered positions.
- **Auto-Verify on 6th Digit (No Verify Button Required):**
  - **Mismatch (`state-error`):** Horizontal spring shake impulse, crimson-red liquid thread & bloom, centered small `"Incorrect code"` helper label underneath, then automatic reset back to idle after `~1.6s`.
  - **Match (`state-verified`):** Digits glide upward and fade out while the liquid thread contracts inward into a centered **`~66px` circular liquid-glass medallion** with a luminous champagne-gold rim, animated stroke-draw checkmark (`✓`), and `"Verified"` text underneath.

### 3. Input Accessibility & Mobile Support
- Uses a hidden `<input type="text" inputmode="numeric" pattern="[0-9]*" autocomplete="one-time-code" maxlength="6">` focused on tap/click anywhere on the stage.
- Supports desktop keyboard entry, `Backspace`, `Escape` reset, full 6-digit `Cmd+V` / `Ctrl+V` clipboard paste, and mobile numeric keypads + SMS autofill (`one-time-code`).

## Workflow When Applying to a New Project

1. Read `assets/liquidglass.html` via `get_skill_resources` to reuse the exact `Spring` class, WebGL GLSL SDF shader, Canvas 2D fallback, and CSS transitions.
2. Remove the `.demo-bar` footer in production and replace `verifyCode()`'s demo `EXPECTED_CODE === "123456"` check with the real backend OTP verification call (REST API, Firebase Auth, or `google.script.run`).
3. Keep auto-verification on the 6th digit (with an optional subtle resend timer link below `.status-text` only if the product requires resending SMS/email codes).
4. Verify keyboard typing, clipboard paste, `Backspace`, error reset, and mobile numeric keypad behavior before finishing.
