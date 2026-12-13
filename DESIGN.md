---
name: Downy
description: Nyx pixel-aurora night-sky design system for Downy's desktop app and web surface.
colors:
  nyx-violet: "#8a7fe8"
  aurora-periwinkle: "#6f8cff"
  starlight-lavender: "#b4aaff"
  mist-lavender: "#e6e2ff"
  indigo-glow: "#7864ff"
  deep-violet: "#4a3cc4"
  segment-start: "#6f6cf0"
  segment-end: "#a99fff"
  segment-complete: "#5d57c9"
  ice-cyan: "#56a9d5"
  ice-surface: "#0b1a24"
  rose-petal: "#d970a4"
  rose-surface: "#21101b"
  mint-complete: "#8fdcc0"
  amber-pause: "#e8c27c"
  rose-retry: "#e0648f"
  rose-retry-hi: "#ff9ebf"
  sky-void: "#000000"
  surface-inset: "#040410"
  surface-deep: "#07061a"
  surface-base: "#0b0a1e"
  surface-raised: "#0f0d2b"
  track-base: "#16143a"
  track-mid: "#1d1a4a"
  track-strong: "#262260"
  text-primary: "#f1f0ff"
  text-soft: "#d9d6f2"
  text-muted: "#aba8c7"
  text-faint: "#928eb3"
  pure-white: "#ffffff"
typography:
  display:
    fontFamily: '"Schibsted Grotesk", -apple-system, BlinkMacSystemFont, "Segoe UI", system-ui, sans-serif'
    fontSize: "clamp(2.35rem, 4.1vw, 3.6rem)"
    fontWeight: 700
    lineHeight: 1.06
    letterSpacing: "-0.03em"
  headline:
    fontFamily: '"Schibsted Grotesk", -apple-system, BlinkMacSystemFont, "Segoe UI", system-ui, sans-serif'
    fontSize: "clamp(1.8rem, 3vw, 2.55rem)"
    fontWeight: 700
    lineHeight: 1.12
    letterSpacing: "-0.025em"
  title:
    fontFamily: '"Schibsted Grotesk", -apple-system, BlinkMacSystemFont, "Segoe UI", system-ui, sans-serif'
    fontSize: "1.375rem"
    fontWeight: 700
    lineHeight: 1.2
    letterSpacing: "-0.02em"
  body:
    fontFamily: '"Source Sans 3", -apple-system, BlinkMacSystemFont, "Segoe UI", system-ui, sans-serif'
    fontSize: "16.5px"
    fontWeight: 400
    lineHeight: 1.6
    letterSpacing: "normal"
  label:
    fontFamily: '"Source Sans 3", -apple-system, BlinkMacSystemFont, "Segoe UI", system-ui, sans-serif'
    fontSize: "13px"
    fontWeight: 500
    lineHeight: 1.4
    letterSpacing: "normal"
  mono:
    fontFamily: '"Chivo Mono", ui-monospace, SFMono-Regular, Consolas, monospace'
    fontSize: "13px"
    fontWeight: 400
    lineHeight: 1.5
    letterSpacing: "normal"
    fontFeature: "tnum"
rounded:
  track: "4px"
  chip: "8px"
  control: "9px"
  button: "11px"
  row: "12px"
  panel: "16px"
  desktop-lg: "22px"
spacing:
  xs: "6px"
  sm: "12px"
  md: "16px"
  lg: "24px"
  xl: "36px"
  band: "clamp(68px, 9vh, 112px)"
components:
  button-primary:
    backgroundColor: "{colors.nyx-violet}"
    textColor: "{colors.pure-white}"
    rounded: "{rounded.button}"
    padding: "0 18px"
    height: "44px"
  button-quiet:
    backgroundColor: "{colors.surface-base}"
    textColor: "{colors.text-primary}"
    rounded: "{rounded.button}"
    padding: "0 18px"
    height: "44px"
  button-ghost:
    backgroundColor: "transparent"
    textColor: "{colors.text-muted}"
    rounded: "{rounded.button}"
    padding: "0 12px"
    height: "44px"
  button-ghost-hover:
    textColor: "{colors.text-primary}"
  chip:
    backgroundColor: "{colors.surface-inset}"
    textColor: "{colors.text-muted}"
    rounded: "{rounded.chip}"
    padding: "0 11px"
    height: "28px"
  chip-active:
    backgroundColor: "{colors.surface-raised}"
    textColor: "{colors.text-primary}"
  panel-glass:
    backgroundColor: "{colors.surface-base}"
    textColor: "{colors.text-primary}"
    rounded: "{rounded.panel}"
    padding: "24px"
  segbar:
    backgroundColor: "{colors.track-mid}"
    rounded: "{rounded.track}"
    height: "18px"
  theme-switch:
    backgroundColor: "{colors.surface-inset}"
    textColor: "{colors.text-muted}"
    rounded: "{rounded.control}"
    padding: "3px"
  topbar:
    backgroundColor: "{colors.surface-deep}"
    textColor: "{colors.text-primary}"
    padding: "0 24px"
    height: "64px"
---

# Design System: Downy

## Overview

**Creative North Star: "The Night-Sky Instrument"**

Downy's visual world pairs a nocturnal pixel-aurora backdrop with precision telemetry surfaces. Every screen opens onto a true-black sky grounded by nearest-neighbor pixel artwork (`sky.png`) and translucent deep-indigo glass panels that reveal live download mechanics—segmented byte lanes, work-stealing flashes, and rolling transfer speeds—without loud chrome or marketing clutter.

The aesthetic balances quiet atmospheric depth with strict engineering legibility. Surfaces stay dark, flat-edged, and softly frosted; accents illuminate only active progress, selected controls, and primary actions; and motion serves exclusively as physical feedback for state changes (a stretching tab pill, blurring text morphs, or a brief amber flash when an idle lane splits a slow segment).

The system natively supports three live color atmospheres—Original (violet-indigo), Ice (cool cyan), and Rose (magenta-petal)—all driven from the same bitmap via CSS hue rotation and `color-mix()` token derivation so contrast and hierarchy hold constant across themes.

**Key Characteristics:**
- Pure-black pixel-aurora sky canvas (`#000000` with `image-rendering: pixelated` artwork) behind frosted dark glass containers
- Pixel-grid segmented progress instruments (`3px` grid overlay, `2px` black lane dividers) as the visual signature
- Live three-mode theme engine (Original, Ice, Rose) derived from four anchor tokens plus `hue-rotate()`
- Geometric display headings paired with humanist body prose and strict tabular monospace for all live metrics and paths
- Physical, spring-and-ease-out micro-motion that halts cleanly under `prefers-reduced-motion: reduce`

## Colors

A dark, high-contrast indigo-black palette anchored on pure black and illuminated by cool violet accents, restrained semantic telemetry states, and two live hue-rotated sister themes.

### Primary
- **Nyx Violet** (`nyx-violet`): Primary brand accent used for active glass tint gradients, checkbox accents, selection fills, and the Original theme swatch.
- **Aurora Periwinkle** (`aurora-periwinkle`): Secondary gradient stop paired with Nyx Violet in glass tints, selected tab fills, and glowing primary buttons.
- **Starlight Lavender** (`starlight-lavender`): High-luminance accent used for keyboard focus rings (`2px solid`), active tab counters, icons in structural lists, trim handles, and pulsing active status indicators.
- **Mist Lavender** (`mist-lavender`): High-contrast tinted ink for body links, inline code labels, active status text, and the `2px` leading edge of live progress segments.
- **Indigo Glow** (`indigo-glow`): Ambient inner-rim glow color inside glass cards and the subtle radial sky horizon wash.
- **Deep Violet** (`deep-violet`): Deepened accent stop anchoring the lower edge of primary CTA gradients and active setup step badges.
- **Segment Gradient** (`segment-start`, `segment-end`, `segment-complete`): Dedicated progress-bar ramp—live lanes sweep from `segment-start` to `segment-end`, while finished slices settle into calmer `segment-complete`.
- **Theme Anchors** (`ice-cyan`, `ice-surface`, `rose-petal`, `rose-surface`): Re-anchor the entire palette under `[data-theme="ice"]` (`hue-rotate(303deg)`) and `[data-theme="rose"]` (`hue-rotate(73deg)`), with all intermediate surfaces and inks computed via `color-mix()`.

### Secondary
- **Mint Complete** (`mint-complete`): Reserved for completed downloads, finished progress bars, and verified remote ZIP central-directory indicators.
- **Amber Pause** (`amber-pause`): Reserved for paused queue states, duplicate-download warnings, and the `680ms` work-steal flash when a worker splits another lane.
- **Rose Retry** (`rose-retry`, `rose-retry-hi`): Reserved for HTTP 429/5xx retry lanes and error alerts. Under `[data-theme="rose"]`, these shift to coral (`#f05a45` and `#ff8f78`) to remain unmistakably separate from the pink theme accent.

### Neutral
- **Sky Void** (`sky-void`): True black canvas beneath the pixel sky, scrollbar track, and inter-segment pixel dividers.
- **Surface Ramp** (`surface-inset`, `surface-deep`, `surface-base`, `surface-raised`): Four-step deep indigo elevation ramp from recessed code/tree wells and sticky topbar backdrops up to frosted panels and active selected states.
- **Track Ramp** (`track-base`, `track-mid`, `track-strong`): Three-step dark indigo container fills for empty progress tracks and unallocated byte slices.
- **Text Ramp** (`text-primary`, `text-soft`, `text-muted`, `text-faint`, `pure-white`): Cool lavender-tinted off-whites calibrated for legibility over dark indigo glass; `pure-white` is reserved for primary CTA labels and active step numerals.
- **Hairline Strokes**: Neutral white-alpha borders (`#ffffff0c` soft dividers, `#ffffff16` standard borders) and accent-alpha borders (`rgb(from var(--accent-hi) r g b / 20%)`) separate layers without heavy lines.

### Named Rules
**The True-Black Sky Rule.** Surfaces float over pure black (`#000000`) layered with pixelated `sky.png` rather than flat gray backdrops; glass containers earn legibility through translucent indigo tints and subtle backdrop blur rather than opaque slabs.

**The Hue-Safe Semantic Rule.** Semantic hues (`mint-complete`, `amber-pause`, `rose-retry`) communicate only real transfer or verification state. When the Rose theme makes the accent pink, error tokens automatically shift to coral (`#f05a45` / `#ff8f78`) so retry and failure signals never blend into chrome.

**The One-Hue Theme Engine Rule.** Alternate themes (`ice`, `rose`) override only four color anchors (`--accent`, `--accent-2`, `--accent-hi`, `--surface`) plus `--sky-filter`; every derived surface, track, and ink computes via `color-mix()` so contrast ratios stay locked across all three palettes.

## Typography

**Display Font:** Schibsted Grotesk (with `-apple-system, BlinkMacSystemFont, "Segoe UI", system-ui, sans-serif` fallback)
**Body Font:** Source Sans 3 (with `-apple-system, BlinkMacSystemFont, "Segoe UI", system-ui, sans-serif` fallback)
**Label/Mono Font:** Chivo Mono (with `ui-monospace, SFMono-Regular, Consolas, monospace` fallback)

**Character:** Tight, confident geometric display headings (`Schibsted Grotesk`) carry headlines and live speed readouts with crisp authority, paired with open, calm `Source Sans 3` prose and strict tabular `Chivo Mono` for speeds, byte ranges, filenames, paths, and shell commands. (The Electron desktop app currently renders body and headings in the OS sans-serif stack with `cv11`/`ss01` features; web and new cross-surface UI follow this three-family pairing.)

### Hierarchy
- **Display** (`700`, `clamp(2.35rem, 4.1vw, 3.6rem)`, line-height `1.06`, tracking `-0.03em`): Hero headline and primary speed readout (`clamp(2rem, 3.2vw, 2.65rem)`), balanced across lines with `text-wrap: balance`.
- **Headline** (`700`, `clamp(1.8rem, 3vw, 2.55rem)`, line-height `1.12`, tracking `-0.025em`): Major section headings and closing download callout (`clamp(1.9rem, 3.2vw, 2.65rem)`).
- **Title** (`700`, `16.5px–22px`, line-height `1.2`, tracking `-0.02em`): Workbench panel headings (`22px`), engineering ledger titles (`18px`), and engine note headings (`16.5px`).
- **Body** (`400`, `16.5px` base / `14.5px–16px` secondary copy, line-height `1.6`): Lead copy and technical explanations, constrained to `50ch–68ch` max measure for comfortable scanning.
- **Label** (`500–600`, `12.5px–14.5px`, line-height `1.4`): Navigation links (`14px`), buttons (`14.5px`), toggle chips (`12.5px–13.5px`), and metadata captions (`12px–13px`).
- **Mono / Telemetry** (`400–500`, `12px–13px`, line-height `1.5–1.9`, `tabular-nums`): Transfer rates, remaining time, byte offsets, ZIP paths, folder trees, version tags, inline code (`0.875em`), `<kbd>` caps (`0.82em`), and build command blocks.

### Named Rules
**The Tabular Telemetry Rule.** Every live metric, percentage, byte offset, filename, release tag, and command uses `Chivo Mono` or `font-variant-numeric: tabular-nums` so continuously updating numbers never shift horizontally.

**The Earned-Heading Rule.** Sections open directly with a balanced `Schibsted Grotesk` heading and plainspoken lead sentence—never decorative uppercase eyebrows, category kickers, or pill tags stacked above headings.

## Layout

Downy uses a single centered container (`min(1160px, 100%)`) floating above a fixed full-viewport pixel-aurora canvas, with `24px` horizontal gutters on desktop (`16px` under `780px`). The Electron desktop app mirrors this calm single-column geometry inside a `760px` centered flow.

Vertical rhythm runs in generous sectional bands (`clamp(68px, 9vh, 112px)` top/bottom padding) separated by `1px` soft hairlines (`#ffffff0c`), alternating sky-open bands with darkened translucent indigo bands (`rgb(from var(--surface-deep) / 58%)`) so long pages maintain visual cadence without boxing every paragraph in a card.

Within bands, asymmetric two-column splits pair explanation with live mechanics:
- **Hero grid**: `1fr` copy column beside `1.06fr` interactive desktop window (`gap: clamp(32px, 4.5vw, 56px)`).
- **Workbench split**: `0.9fr` technical prose beside `1.15fr` interactive trim/ZIP/folder demo.
- **Setup walkthrough**: `0.92fr` 7-step interactive list beside a sticky `1.08fr` `16:9` animated recording viewer (`top: 84px`).
- **Engineering ledger**: `2-column` hairline-ruled `<dl>` grid (`56px` column gap, `26px` vertical row padding) with zero card boxes.
- **Lane monitor**: `4-column` grid (`10px` gap) tracking eight parallel workers beneath the full-width segmented byte map.

Responsive breakpoints adapt structure cleanly:
- **`1024px`**: Hero, workbench, setup, and closing splits collapse to one column; lane grid drops to 2 columns; engine notes stack vertically; setup viewer unsticks and moves above the step list (`order: -1`).
- **`780px`**: Outer horizontal padding tightens to `16px`; topbar shrinks to `58px`; top nav links hide; theme switcher collapses to compact color swatches; ledger collapses to 1 column; panel padding tightens to `16px`.
- **`480px`**: Hero CTAs stack full-width; workbench tabs expand to equal-width full-row tabs; lane cards tighten to `8px 10px` padding.

### Named Rules
**The Instrument-First Rhythm Rule.** Major sections pair direct technical prose with an interactive simulation, byte map, or real recorded walkthrough rather than repeating grids of uniform icon cards.

## Elevation & Depth

Downy is a translucent-glass, inner-lit system rather than a drop-shadow system. Surfaces sit flat against the night sky and express layering through `backdrop-filter: blur(12px–18px)`, progressive deep-indigo tint opacity, hairline `1px` borders, and subtle specular inner rim highlights at the top edge. Outer box shadows are avoided on structural panels and reserved strictly for primary glowing CTAs and text scrims floating directly over the aurora sky.

### Shadow Vocabulary
- **Primary Glow Edge** (`box-shadow: inset 0 1px 0 #ffffff2e, 0 0 0 1px rgb(from var(--accent-hi) r g b / 30%), 0 12px 26px -14px rgb(0 0 0 / 78%)`): Elevates the primary download CTA with a crisp top specular rim, tinted outer hairline, and focused downward grounding shadow.
- **Glass Surface Rim** (`box-shadow: inset 0 -18px 28px -20px rgb(from var(--accent-glow) r g b / 42%), inset 0 1px 0 #ffffff12`): Adds subtle bottom accent bounce and a `1px` top specular edge to translucent glass surfaces and desktop search inputs.
- **Sliding Pill Highlight** (`box-shadow: inset 0 1px 0 #ffffff14`): Defines the active sliding tab/theme indicator inside recessed `--inset-glass` tracks (desktop adds `inset 0 -14px 22px -16px rgb(from var(--accent-glow) r g b / 55%)`).
- **Sky Text Scrim** (`text-shadow: 0 4px 28px rgb(0 0 0 / 72%)` on web hero display; `0 2px 18px #000000b3` on desktop sky overlays): Protects display typography sitting directly on top of the illuminated aurora bitmap.

### Named Rules
**The Glass-Over-Drop-Shadow Rule.** Convey elevation with translucent indigo glass (`backdrop-filter: blur(14px–18px)`), `1px` borders, and `inset 0 1px 0` top highlights instead of heavy dark outer box shadows.

## Shapes

Corner geometry scales strictly with container hierarchy so dense telemetry controls stay sharp while outer windows feel calm and deliberate:
- **Telemetry tracks** (`4px` / `5px` on large offset map): Crisp rectangular progress bars and remote ZIP byte maps.
- **Chips and nav links** (`8px`): Compact speed-cap chips, workbench tabs, and file-tree hover rows.
- **Compact controls & switchers** (`9px`–`10px`): Icon buttons, scenario toggles, theme switcher tracks, and worker lane tiles.
- **Action buttons & code wells** (`11px`): Primary, quiet, and ghost CTA buttons, plus the folder tree preview.
- **Nested rows & step items** (`12px`): Download queue rows, setup step buttons, and video preview frames.
- **Outer glass panels** (`16px` web; `22px` desktop `--r-lg`): Interactive app window, engine visualizer, workbench panels, setup viewer, and desktop composer.

Pixel-craft accents keep the Nyx identity unmistakable: `sky.png` and `icon.png` always render with `image-rendering: pixelated`; status dots (`7px × 7px`) and theme swatches (`8px × 8px`) use crisp `2px` corners instead of circles; and `.segbar` overlays a repeating `3px × 3px` black pixel grid (`--grid-pat`) across every progress fill.

## Components

Every component is built to feel tactile, calm, and legible against dark glass—never glossy or overly animated.

### Buttons
Purposeful, grounded controls with crisp `11px` corners and immediate brightness or tint response.
- **Shape:** Gently rounded rectangle (`11px` radius for primary/quiet/ghost CTAs, `44px` min-height; `9px` radius and `34px` height for compact in-window `.app-btn` and `.app-icon-btn`).
- **Primary:** Multi-layer `--glow-fill` (top radial white highlight + `150deg` violet-to-periwinkle gradient over `surface-raised`), `pure-white` `14.5px` weight `600` text, `0 18px` padding, and Primary Glow Edge shadow.
- **Hover / Focus / Active:** Primary brightens (`filter: brightness(1.14)`); all buttons depress `1px` on `:active` (`transform: translateY(1px)`, `140ms var(--ease-out)`); `:focus-visible` draws `2px solid var(--accent-hi)` with `2px` offset.
- **Quiet / Ghost:** Quiet uses translucent tinted glass (`--glass-tint, --glass`) with `blur(12px)` and `--line-accent` border, shifting to `--selected-fill` on hover. Ghost uses transparent background with `text-muted` ink, shifting to `text-primary` on `--accent-hover`.

### Chips & Toggle Controls
Compact recessed toggles for speed caps, subtitle output modes, and engine simulation scenarios.
- **Style:** Recessed `--inset-glass` background, `1px solid var(--line)` border, `text-muted` `12.5px–13.5px` weight `500` label, `8px` radius (`28px` height, `0 11px` padding for `.cap-chip`) or `9px` radius (`36px` height, `0 14px` padding for `.ctrl-btn`).
- **State:** Hover shifts text to `text-primary` and border to `--line-accent`. Active (`aria-pressed="true"`) fills with `--selected-fill` gradient, `text-primary` ink, and `--line-accent` border.

### Cards / Containers
Frosted indigo-glass instruments that frame live simulations, code snippets, and setup recordings.
- **Corner Style:** `16px` radius on major panels (`.app-window`, `.engine-panel`, `.wb-panel`, `.setup-viewer`); `14px` on `.source-box`; `12px` on nested `.app-row` items.
- **Background:** Tinted glass gradient (`--glass-tint`) over `color-mix(in srgb, var(--surface) 84%, #000)` with `backdrop-filter: blur(14px–18px)`; recessed inner boxes (`.source-box`, `.folder-tree`, `.viewer-frame`) use `surface-inset`.
- **Shadow Strategy:** Flat exterior with `inset 0 1px 0 #ffffff14` top edge highlight on `.app-window`; relies on backdrop blur and border contrast rather than drop shadows.
- **Border:** `1px solid var(--line)` at rest, stepping up to `var(--line-accent)` for featured interactive instruments (`.app-window`, `.setup-viewer`).
- **Internal Padding:** `20px–28px` on desktop, tightening to `16px` below `780px`.

### Inputs / Fields
Recessed dark controls and tactile direct-manipulation widgets with unmistakable focus visibility.
- **Style:** Desktop search bar uses a `16px`-radius frosted glass pill (`height: 34px` input, transparent background, `text-faint` placeholder) that acquires a `1px` `--accent-hi` ring on `:focus-within`. Interactive ZIP list rows use native checkboxes tinted with `accent-color: var(--accent)` inside `8px`-radius hover rows.
- **Trim Filmstrip Scrubber:** `52px`-tall `surface-deep` track (`9px` radius, `1px solid var(--line)`) with `14px`-wide `starlight-lavender` left/right trim handles, `2px` center grip bars, darkened outside-clip shades (`rgb(0 0 0 / 68%)`), and full Arrow / `Shift+Arrow` keyboard support.

### Navigation & Sliding-Pill Switchers
A sticky frosted top bar paired with physics-driven segmented tab and theme switchers.
- **Top Bar:** Sticky `64px` bar (`58px` below `780px`), `rgb(from var(--surface-deep) / 72%)` with `blur(16px)` and `1px` bottom hairline. Left brand pairs a `24px` pixelated `icon.png` with `18px` bold `Schibsted Grotesk` wordmark; center links (`14px`, `text-muted`, `6px 12px` padding, `8px` radius) highlight with `--accent-hover`.
- **Sliding-Pill Switchers (`.theme-switch`, `.app-tabs`, `.wb-tabs`):** Recessed `--inset-glass` container (`3px–4px` padding) with an absolutely positioned `.pill` (`--selected-fill` + top inner hairline) that stretches horizontally as it glides between tabs (`360ms` web / `480ms` spring desktop) and snaps cleanly under `prefers-reduced-motion`.

### Segmented Progress Bar (Signature Component)
Downy's signature byte-offset instrument showing parallel connections and live work stealing in real time.
- **Geometry:** `18px` tall (`4px` radius) in queue views and `26px` tall (`5px` radius) in the byte-offset map, filled with `track-mid` background and an absolute `::after` `3px × 3px` black pixel-grid overlay.
- **Lanes & States:** Individual `.seg` slices sit on `track-strong` separated by `2px solid #000000` vertical dividers. Active slices fill with `linear-gradient(90deg, var(--fill-start), var(--fill-end))` capped by a sharp `2px 0 0 var(--accent-ink)` leading edge; finished slices settle to `segment-complete`; retry lanes turn `rose-retry` with a `rose-retry-hi` leading edge; work-steal splits trigger a `680ms` `amber-pause` inset border flash (`stealFlash`); completed bars shift uniformly to `mint-complete`.

## Do's and Don'ts

### Do:
- **Do** anchor every dark surface over the true-black (`#000000`) pixel-aurora sky using translucent indigo glass (`backdrop-filter: blur(12px–18px)`) and `1px` hairline borders.
- **Do** keep `image-rendering: pixelated` on `sky.png` and `icon.png`, and keep the `3px × 3px` black pixel grid (`--grid-pat`) over segmented progress bars.
- **Do** use `Chivo Mono` or `font-variant-numeric: tabular-nums` for every live speed, byte offset, percentage, filename, path, version tag, and command.
- **Do** route all alternate theme colors through the four base theme tokens (`--accent`, `--accent-2`, `--accent-hi`, `--surface`) and `color-mix()` so Original, Ice, and Rose stay balanced—and shift `--rose` errors to coral (`#f05a45`) under Rose.
- **Do** preserve `2px solid var(--accent-hi)` (`2px` offset) `:focus-visible` rings on all interactive elements and honor `@media (prefers-reduced-motion: reduce)` by halting continuous animations and collapsing transitions.

### Don't:
- **Don't** place decorative uppercase eyebrows, category kickers, or promotional pill tags above section headings (violates The Earned-Heading Rule).
- **Don't** replace translucent glass panels and `1px` inner rims with opaque flat gray cards or heavy blurred outer drop shadows.
- **Don't** use `mint-complete`, `amber-pause`, or `rose-retry` for purely decorative accents; keep them exclusively for completion, pause/steal/duplicate warnings, and retry/error states.
- **Don't** hardcode theme-specific hex values inside component rules when `color-mix()` or theme variables can derive them automatically across Original, Ice, and Rose.
- **Don't** blur or smooth-scale pixel-art assets (`sky.png`, `icon.png`) or substitute circular neon dots for Downy's crisp `2px`-radius status squares and swatches.
