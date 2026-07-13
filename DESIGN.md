# Life Replay — Design System

## Design Read

**Reading this as:** Premium consumer mobile-first web app for nostalgic memory exploration, with a cinematic-emotional design language, leaning toward dark-mode-first Apple-inspired minimalism with Spotify Wrapped-style animated moments.

**Color Strategy:** Committed — dark theater-inspired background makes photos "pop." Rose accent provides warmth and emotional resonance.

**Dials:**
- DESIGN_VARIANCE: 7 — asymmetric bento layouts, varied card sizes, intentional white space
- MOTION_INTENSITY: 7 — purposeful animations that serve memory revelation
- VISUAL_DENSITY: 3 — airy, generous spacing, photographic content breathes

## Brand Voice

- **Tone:** Warm, nostalgic, poetic but never saccharine
- **Register:** First-person intimate ("You discovered this hidden café...") not third-person clinical
- **Avoid:** "Capture," "Share," "Upload" — functional verbs
- **Prefer:** "Rediscover," "Relive," "Your story," "Remember when..."
- **Personality:** Like a close friend showing you an old photo album — excited, warm, slightly in awe of time passing

## Core Experience Pillars

1. **Photos are heroes** — UI is a stage, never a distraction
2. **Dark theater default** — OLED black makes memories glow
3. **Every interaction surprises** — micro-animations, staggered reveals, spring physics
4. **Cinematic pacing** — generous whitespace, slow transitions, content breathes
5. **Emotional typography** — large display type for mood-setting, refined body for details

## Visual Identity

### Logo System

- **Primary Logo:** Custom wordmark in Clash Display Bold, with a subtle infinity-möbius motif replacing the "e" in "Replay"
- **Icon Mark:** A stylized infinity loop formed by two overlapping photo corners
- **Animation:** Logo pulse on app launch — gentle breathing scale (0.98 → 1.02 → 1.0) over 3s

### Color Rules

- Never use pure black (#000) — always off-black with hue tint
- Rose accent is the single emotional pop — use sparingly for CTAs and highlights
- Gradient hero backgrounds for featured stories only (max 1 per screen)
- Photo thumbnails get no borders — they float on the dark canvas
- Glass effects reserved for navigation chrome (tab bar, modals) — never on content

### Typography Rules

- Display headlines never exceed 6rem
- Body text always ≤ 75ch width
- Date/year badges are in monospace for contrast
- Never use all-caps for body content
- Caption text on photos has 0.5px text-shadow for readability
- Font loading: `font-display: swap` with `size-adjust` to prevent layout shift

### Spacing Rules

- Section padding: py-24 (96px) as default, py-32 (128px) for hero sections
- Card gaps: gap-6 (24px) for grids, gap-4 (16px) for tight layouts
- Between paragraphs: space-y-4 (16px)
- Content max-width: 1400px for desktop, full-bleed on mobile

### Motion Principles

1. **All motion communicates** — hierarchy (scale), narrative (slide), state (fade), feedback (spring)
2. **Spring physics** over linear easing — natural feel
3. **Stagger reveals** — never all-at-once entrances
4. **Reduced motion** — every animation has a static fallback
5. **Duration discipline**:
   - Micro-interactions: 150-300ms
   - Screen transitions: 400-600ms
   - Story reveals: 600-1200ms
   - Cinematic transitions: 1200-2000ms

### Anti-Patterns (Banned)

- No Material Design components (boring, overused)
- No admin dashboard aesthetics (no data tables, no sidebar menus)
- No generic card grids with icons + text
- No gradient text on headlines
- No side-stripe colored borders on cards
- No "01 / 02 / 03" section numbers
- No tiny uppercase tracked eyebrows above every section
- No hand-drawn SVG illustrations
- No emojis as icons
- No purple/blue AI gradients (our accent is rose, not "AI purple")
- No ghost cards (border + wide shadow together — pick one)
- No border-radius above 16px on cards (leave pill radius for buttons/tags)

## Tone & Imagery

- **Photography style:** Warm, candid, human — professional photography for marketing
- **Illustration:** None — real photos are our illustration
- **Icons:** Phosphor icons, stroke-width 1.5, outline style only
- **Mascot:** None — product speaks for itself
- **Empty states:** Beautiful editorial photography with overlays, not illustrations

## Dark Mode Specifics

- Default theme is dark — OLED-friendly backgrounds
- Light mode is available but secondary — optimized for bright environments
- In light mode, accent rose slightly darkens (—color-accent: oklch(0.55 0.22 340))
- Tab bar is glass in both modes
- Photo overlays are darker in light mode to maintain contrast

## Component Design Rules

### Cards
- No borders on cards — use subtle background elevation difference
- Max border-radius: 12px (lg) to 16px (xl)
- Hover: translateY(-2px) + shadow increase
- Never nest cards

### Buttons
- Primary: filled with —color-accent, white text, border-radius 12px
- Secondary: glass background, border, accent text
- Ghost: transparent, accent text on hover
- All buttons: scale(0.97) on press, 100ms spring
- Min height: 44px

### Inputs
- Glass background, subtle border
- Label above input (never placeholder-as-label)
- Focus ring: 2px accent with 4px offset glow
- Error: red border + error text below

### Navigation
- Tab bar: glass, backdrop-blur-xl, 56px height
- Active tab: accent text color + subtle indicator dot
- Inactive: muted text, no icon color
- No labels on tab icons for Home tab (heart icon is enough)

### Modals / Sheets
- Sheets slide up from bottom (Mobile-first pattern)
- Backdrop: 60% opacity black scrim
- Corner radius: 16px top-only border-radius
- Drag handle at top (24px wide, 4px tall, rounded)
- Content padding: 24px

### Photos
- No borders around photos
- Default aspect ratio: 4:3 for library, 16:9 for stories
- Loading: blur-up placeholder (thumbhash)
- Empty: subtle gradient placeholder
