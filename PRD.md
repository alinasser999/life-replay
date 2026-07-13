# Life Replay — Product Requirements Document

> **Version:** 1.0
> **Status:** Final
> **Author:** Founding Technical Team

---

## Table of Contents

1. [Product Vision](#1-product-vision)
2. [Core Experience Principles](#2-core-experience-principles)
3. [User Personas](#3-user-personas)
4. [Information Architecture](#4-information-architecture)
5. [Screen-by-Screen Specification](#5-screen-by-screen-specification)
6. [User Flows](#6-user-flows)
7. [AI Pipeline](#7-ai-pipeline)
8. [Database Schema](#8-database-schema)
9. [API Design](#9-api-design)
10. [Design System](#10-design-system)
11. [Animation System](#11-animation-system)
12. [Component Architecture](#12-component-architecture)
13. [Performance & Privacy](#13-performance--privacy)
14. [Business Model](#14-business-model)
15. [Milestones](#15-milestones)

---

## 1. Product Vision

### 1.1 Elevator Pitch

Life Replay is an AI memory platform that transforms your photo and video library into a living autobiography. Instead of scrolling through a grid of thumbnails, you explore your life through AI-generated stories, cinematic timelines, interactive maps, and emotional recaps. The product surfaces memories you forgot you had, connects moments you didn't realize were related, and helps you rediscover your own life.

### 1.2 Core Differentiators

| Category | Google Photos | Apple Photos | Life Replay |
|----------|--------------|--------------|-------------|
| Navigation | Grid search | Grid + memories | Story-first exploration |
| AI Depth | Basic categorization | On-device ML | Multi-modal understanding |
| Emotional Design | Utility | Clean | Cinematic, Wrapped-like |
| Outputs | Albums | Memories | Movies, Stories, Recaps |
| Data Model | Flat albums | Curated moments | Graph of life events |
| Discovery | Search bar | "For You" tab | Infinite serendipity |

### 1.3 Success Metrics

- **DAU/MAU ratio** > 40% (people open daily to see "Today's Memory")
- **Weekly session time** > 12 minutes (exploring, not just checking)
- **Share rate** > 15% of generated stories
- **NPS** > 60 (emotional connection drives advocacy)
- **Subscription conversion** > 8% free-to-paid
- **"Surprise & Delight" rate** — users rate surprise moments positively > 90%

---

## 2. Core Experience Principles

1. **Anticipate, don't organize.** Users should never manually tag, sort, or curate. The AI does all the work.
2. **Surprise every session.** Every open should reveal something the user forgot. If we show the same memory twice, it must be through a different lens.
3. **Cinematic, not functional.** Every transition, card, and typography choice should evoke emotion — like watching a film of your life.
4. **Private by design.** All AI processing happens with user consent. Data never leaves without explicit sharing. On-device processing when possible.
5. **Zero learning curve.** A 5-year-old and an 80-year-old should both intuitively navigate the app.
6. **Every pixel earns its place.** No clutter. No redundant information. Every screen element serves the experience.

---

## 3. User Personas

### Persona A: The Nostalgist (Primary)

- **Name:** Maya, 34
- **Occupation:** Product Manager
- **Behavior:** Takes 50-100 photos/week. Has 40,000+ unsorted photos. Opens Google Photos weekly to "find that one photo."
- **Emotional Need:** Wants to feel connected to her past. Stresses about "losing memories."
- **Behavioral Pattern:** Late-night browsing. Shares memories with family. Reacts emotionally to birthday recaps.
- **Power User Potential:** Will become a paid subscriber if the AI consistently surprises her.

### Persona B: The Parent (Secondary)

- **Name:** David, 41
- **Occupation:** Engineer
- **Behavior:** Takes 200+ photos/month of his kids. Has 80,000+ photos. Never organizes.
- **Emotional Need:** Wants his children to have a beautiful record of their childhood.
- **Behavioral Pattern:** Opens app after milestones (birthdays, trips). Shares heavily with grandparents.
- **Power User Potential:** Will pay for premium sharing features and annual recap movies.

### Persona C: The Young Explorer (Tertiary)

- **Name:** Aria, 22
- **Occupation:** College Student
- **Behavior:** Takes photos daily. Lots of screenshots, food, friends, sunsets.
- **Emotional Need:** Identity formation — wants to see "who I was" and "how I've changed."
- **Behavioral Pattern:** High sharing to Instagram/TikTok. Loves statistics (most photographed spot, best smile month).
- **Power User Potential:** Organic growth driver through social sharing.

---

## 4. Information Architecture

### 4.1 Navigation Structure

```
Tab Bar (4 tabs)
├── Home (Today's Memory + Feed)
│   ├── Today's Memory card (full-screen immersive)
│   ├── "This Day" stack (years ago)
│   ├── Recent AI Stories
│   ├── Memory Feed (infinite scroll)
│   └── Quick Action: Import, Generate, Share
│
├── Explore
│   ├── Search Bar (natural language)
│   ├── AI Collections (auto-generated)
│   │   ├── Trips
│   │   ├── People
│   │   ├── Pets
│   │   ├── Food
│   │   ├── Sunsets
│   │   ├── Celebrations
│   │   └── Milestones
│   ├── Interactive Map
│   │   ├── Heat map of photographed locations
│   │   ├── Trip routes overlaid
│   │   └── Pinch-to-zoom year filter
│   └── Timeline (vertical scroll, horizontal year sections)
│
├── Replay
│   ├── AI Stories (card grid)
│   ├── AI Movies (watchable videos)
│   ├── Monthly Recap
│   ├── Yearly Recap (Wrapped-style)
│   └── Life Summary (full autobiography)
│
└── Profile
    ├── User Avatar & Name
    ├── Life Statistics
    │   ├── Total Memories
    │   ├── Countries Visited
    │   ├── Friends Photographed
    │   ├── Most Photographed Person
    │   ├── Top Locations
    │   └── Mood Timeline
    ├── Achievements
    ├── Friend Analysis
    ├── Travel Analysis
    ├── Settings
    ├── Subscription
    └── Share Profile
```

### 4.2 Screen Hierarchy

```
Splash / Launch Screen (1s, animated logo)
├── Auth Screen
│   ├── Sign In
│   ├── Sign Up
│   └── Continue as Guest (limited)
│
├── Onboarding Flow (5 screens, swipable)
│   ├── Welcome
│   ├── Connect Photos (OS permission)
│   ├── AI Preview (what we'll discover)
│   ├── Notification Permission
│   └── First Memory (generated immediately)
│
└── Main App (Tab Bar)
    ├── Home (tab 1)
    ├── Explore (tab 2)
    ├── Replay (tab 3)
    └── Profile (tab 4)
        └── Settings (modal sheet)
            ├── Account
            ├── Privacy
            ├── Notifications
            ├── Data Management
            ├── Subscription
            └── About
```

---

## 5. Screen-by-Screen Specification

### 5.1 Splash / Launch Screen

**Purpose:** Set emotional tone before entering the app.

**UX:**
- Pure black background (OLED-friendly)
- Subtle particle animation — floating light orbs that slowly coalesce into the Life Replay logo
- Tagline appears via typewriter animation: "Your life. Replayed."
- Duration: 1.5s max, skippable after 800ms
- After first launch, transition directly to Home (or Auth if not signed in)

**Edge Cases:**
- Slow network → show cached logo, timeout after 3s
- First cold start vs warm start → cold shows full animation, warm shows simplified

**Animations:**
- Logo: scale in from 0.8 to 1.0 with 0.4s ease-out-expo
- Particles: floating with randomized paths, opacity 0→1→0, 6s loop
- Tagline: typewriter, 30ms per character
- Transition to next screen: 0.6s fade + slight scale up

### 5.2 Authentication

**Purpose:** Secure access with minimal friction.

**UX:**
- Three options: Apple Sign In (iOS), Google Sign In, Email + Magic Link
- No password creation — magic link or OAuth only
- "Continue as Guest" (read-only, no sync, stored locally)
- Full-bleed background with dynamic gradient (shifts hue slowly)
- Centered card with glassmorphism effect

**User Flow:**
1. User selects auth method
2. OAuth flow or email input
3. On success, check if first time → Onboarding or Home
4. Guest mode → local storage only, upgrade prompt in Profile

**Edge Cases:**
- OAuth cancelled → return to auth screen, no error
- Email bounces → inline error "Could not send. Check your email."
- Already authenticated → skip to Home
- Token expired → silent refresh, if fail → re-auth

**Database:**
```sql
-- Auth handled by Supabase Auth (built-in)
-- Custom user profile table:
CREATE TABLE user_profiles (
  id UUID PRIMARY KEY REFERENCES auth.users(id),
  display_name TEXT,
  avatar_url TEXT,
  timezone TEXT DEFAULT 'UTC',
  onboarding_completed BOOLEAN DEFAULT FALSE,
  created_at TIMESTAMPTZ DEFAULT NOW(),
  last_active_at TIMESTAMPTZ DEFAULT NOW(),
  preferences JSONB DEFAULT '{}'
);
```

### 5.3 Onboarding (5 Screens)

**Screen 1: Welcome**
- Full-screen video/gradient background
- Large heading: "Welcome to Your Life"
- Subtext: "We'll transform your memories into something beautiful."
- CTA: "Get Started"

**Screen 2: Connect Photos**
- System permission dialog for photo library access
- Explanation card: "We analyze your photos on-device first. Nothing leaves without your permission."
- Granular control: Select specific albums to include, exclude screenshots
- CTA: "Allow Access" / "Select Albums"
- If denied: "That's okay. You can upload photos manually anytime."

**Screen 3: AI Preview**
- Animated showcase of what the AI discovers
- Cards flip in sequence: "Your Best Trips" → "Your Favorite People" → "Your Life Story"
- Each card has a sample visualization
- CTA: "Start My Journey"

**Screen 4: Notifications**
- "We'll notify you daily with a memory you'll love."
- Sample notification card preview
- Options: "Notify Me Daily" / "Weekly Only" / "Surprise Me"
- CTA: "Continue"

**Screen 5: First Memory**
- AI immediately generates a beautiful memory card from user's first imported photos
- Full-screen presentation: photo(s) + title + date + short AI-written caption
- "This is your first memory."  
- CTA: "Enter Your Life" (enters the app)

**Edge Cases:**
- Zero photos → show beautiful empty state with sample memories and upload button
- Photos still syncing → progressive loading with shimmer skeleton
- Onboarding interrupted → resume from last completed step

**Animations:**
- Each screen: slide in from right, 0.5s ease-out-expo
- Progress indicator: 5 dots, animated fill
- Cards: staggered entrance, each 0.1s apart, with spring physics
- First memory reveal: slow zoom-in with crossfade, 1.2s

### 5.4 Home — Today's Memory

**Purpose:** The first thing users see every day. Should evoke emotion immediately.

**UX:**
- Full-screen immersive layout
- Top: Date + Greeting ("Good Morning, Maya")
- Hero: Giant memory card (today's date in past years)
  - Photo(s) spanning full width
  - Overlay gradient (bottom-to-top)
  - Year badge ("3 Years Ago")
  - AI-written caption: "You and Sarah exploring that hidden bookshop in Kyoto. You'd just discovered you both loved Murakami."
  - "More from this day" pill (horizontally scrollable strip below)
- Below hero: Activity Feed
  - "Your Week in Review" — 5 best photos from past 7 days
  - "AI Just Discovered..." — new AI insights
  - "Friends in Your Photos" — people detected recently
- Bottom: Quick actions (pill-style buttons)
  - "Generate Story"
  - "Share This Memory"
  - "Add to Collection"

**Interaction Design:**
- Tap memory → full-screen memory viewer with swipe
- Long press memory → haptic feedback, context menu (Share, Save, Hide)
- Pull down → refresh for new memories
- Scroll down → feed continues infinitely
- Double-tap photo → like/heart (private, used for AI training)
- Swipe left on "This Day" cards → dismiss, swipe right → save

**State Variations:**
- **Empty (new user):** "Welcome! We're analyzing your photos. Check back soon." + shimmer skeleton
- **Morning:** Warm gradient, "Good Morning"
- **Afternoon:** Clean white/light, "Good Afternoon"
- **Evening:** Dark mode, "Good Evening"
- **First memory of day:** Notification-style entrance animation
- **No memory for today:** Show a "random memory" or "On This Day" from any past year

**Animations:**
- Hero card entrance: scale 0.95→1.0, opacity 0→1, 0.6s ease-out-expo
- Year badge: slides in from left after hero, 0.3s delay
- Caption: fades in, 0.4s delay
- Scroll strip: staggered entrance
- Refresh: custom pull-to-refresh with memory particles

**Accessibility:**
- Alt text on all photos (AI-generated descriptions)
- VoiceOver support for memory cards
- Reduced motion: static fade instead of complex animations
- High contrast text on photo overlays

### 5.5 Explore — Search & Discovery

**Purpose:** Intentional discovery of memories.

**UX:**
- **Search Bar** (top, persistent)
  - Placeholder: "Search your memories..."
  - Natural language support: "sunsets in hawaii", "birthday 2023", "photos with mom", "beach trips"
  - Voice search button (microphone icon)
  - Recent searches
  - Search results as beautiful card grid

- **AI Collections** (auto-generated, below search)
  - Horizontal scroll of category pills (Trips, People, Pets, Food, Sunsets, etc.)
  - Each pill opens a full-page collection view
  - Collection view: cover photo (large), title, count, date range, map of locations, AI summary

- **Timeline** (below collections, accessible via "Timeline" button)
  - Vertical year rows
  - Each year is expandable
  - Within year: month-by-month horizontal scroll
  - Photos in chronological order, grouped into AI-detected events
  - Pinch to zoom: zoom out = more years visible, zoom in = more detail

- **Interactive Map**
  - Full-screen map view
  - Photo clusters as heat points
  - Trip routes overlaid as beautiful curved lines
  - Tap cluster → photo strip
  - Year filter slider at bottom
  - "Go to random memory" button (serendipity mode)

**Empty State:**
- "Your memories will appear here as we analyze them."
- Estimated time remaining for AI analysis
- Option to manually trigger analysis

**Edge Cases:**
- No results → "We couldn't find that. Try: 'beach', '2022', or 'Sarah'."
- Very large libraries (>100K photos) → batch processing, show partial results
- Map without location data → "Enable location in photos to see your map"

**API Endpoints:**
```
GET /api/memories/search?q={query}&year={year}&person={id}&location={id}
GET /api/collections
GET /api/collections/:id
GET /api/timeline?year={year}
GET /api/map/clusters?sw_lat={}&sw_lng={}&ne_lat={}&ne_lng={}
GET /api/map/trips
```

**Animations:**
- Search results: staggered grid entrance
- Map pins: popping in with spring animation
- Timeline year expand: smooth height transition
- Collection cards: parallax on scroll

### 5.6 Replay — Stories & Movies

**Purpose:** The magical output of the AI — consumable memories.

**UX:**
- **Header:** "Your Replays" with large, elegant typography
- **Hero Section:** Featured Replay (largest card)
  - Could be "2024: A Year in Review" or "Your Hawaii Trip"
  - Cover image with title overlay, play button, duration badge
  - Tapping enters full-screen replay experience

- **Story Grid** (below hero)
  - Masonry/card layout
  - Each card: cover image, title, date, type badge (Story / Movie / Recap)
  - Infinite scroll with pull-to-refresh
  - Filter pills: All, Stories, Movies, Monthly, Yearly

- **Full-Screen Replay Experience**
  - **Stories:** Full-screen, swipeable cards with photos + AI narration text, background music
  - **Movies:** Cinematic video with crossfades, music, AI voiceover (optional), duration 30s-3min
  - **Recaps:** Spotify Wrapped-style animated presentation
  - **Life Summary:** Long-form biography with chapters

**Replay Player Controls:**
- Tap sides: next/previous (stories)
- Swipe down: dismiss
- Share button (top right)
- Save to Collection button
- Like/Heart button
- Auto-play toggle
- Speed control (1x, 1.5x, 2x)
- Music selector (AI-generated or system music)

**Empty State:**
- "No replays yet. Give us a few minutes to analyze your memories."
- "Generate Your First Replay" button

**Edge Cases:**
- Very few photos (>10) → "Mini Story" instead of full recap
- No face detection data → "People" section shows "Unknown faces"
- Video processing fails → fallback to photo slideshow
- Long generation time → progressive loading with preview

**API Endpoints:**
```
POST /api/replays/generate (body: {type: "story"|"movie"|"monthly"|"yearly"|"life", options})
GET /api/replays
GET /api/replays/:id
DELETE /api/replays/:id
POST /api/replays/:id/share
```

**Animations:**
- Story transition: horizontal slide with blur
- Movie player: cinematic fade-to-black between "scenes"
- Recap: Spotify Wrapped-style animated cards with spring transitions
- Card grid entrance: staggered with perspective
- Play button: pulse animation when hovered

### 5.7 Profile & Statistics

**Purpose:** Show users their life quantified beautifully.

**UX:**
- **Header:** Avatar + Name + "Member since [date]"
- **Stats Grid:** Bento-style layout
  - Total Memories (large number)
  - Time Span (e.g., "14 years of memories")
  - Countries / Cities Visited
  - People Detected
  - Most Photographed Person (with preview)
  - Most Photographed Place
  - Best Month (highest photo activity)
  - Mood Estimation (smile percentage)
  
- **Friend Analysis** (expandable section)
  - Grid of detected people (faces)
  - Tap person → their collection (all photos with them)
  - Person card: name (user-labeled or AI-proposed), count, first/last seen, shared memories
  - Relationship timeline: frequency of photos together over time

- **Travel Analysis** (expandable section)
  - Map with visited locations
  - Timeline of trips
  - Stats: total distance, most visited city, longest trip
  - "Unusual places" — locations far from your home

- **Achievements**
  - Badge grid
  - Example badges: "Early Adopter", "Memory Master (10K photos)", "World Traveler (10+ countries)", "Foodie (50+ food photos)", "Sunset Chaser", "Pet Lover"
  - Each badge: icon, title, description, progress bar (if not earned)
  - Rare badges: different visual treatment (gold/silver/bronze)

**Empty State:**
- "Start uploading photos to see your life statistics."
- Progress indicators for AI processing

**Edge Cases:**
- Zero faces detected → "We haven't detected any faces yet. This may take a few hours."
- Only one location → map shows single point with different visualization
- Very new user → show placeholder stats with micro-animations

**Animations:**
- Stat numbers: count-up animation (2s, ease-out)
- Bento cards: staggered entrance with subtle lift
- Achievement unlock: celebration burst animation
- Person card: expand with smooth height transition
- Map points: sequential reveal with path animation

### 5.8 Settings

**Purpose:** Full control over data, privacy, and preferences.

**UX:**
- Modal sheet presentation (slides up from bottom)
- Sections:
  - **Account:** Name, Email, Avatar, Delete Account
  - **Privacy:** 
    - AI Processing Toggle (on/off)
    - Facial Recognition Toggle
    - Location Data Usage
    - Sharing Settings
    - Data Export
    - Delete All Data
  - **Notifications:**
    - Daily Memory (time picker)
    - Weekly Recap
    - Achievements
    - Marketing (opt-in)
  - **Data Management:**
    - Storage Usage
    - Connected Sources (Photo Library, Google Photos, iCloud)
    - Sync Status
    - Re-analyze All
    - Excluded Albums
  - **Appearance:**
    - Theme: Light / Dark / System
    - Accent Color (premium)
  - **Subscription:**
    - Current Plan
    - Manage (App Store / Play Store billing)
    - Restore Purchases
  - **About:**
    - Version
    - Licenses
    - Privacy Policy
    - Terms of Service
    - Contact Support

**Edge Cases:**
- Delete Account → confirmation flow with "Are you sure? Your memories will be permanently deleted." + reason selector + final delete button (red, destructive)
- Storage full → upgrade prompt with tier comparison
- Revoke photo access → graceful degradation, show cached data, notify user

**Animations:**
- Sheet: slide up, 0.4s ease-out-expo
- Section expand: smooth height transition
- Toggles: iOS-style spring animation
- Delete button: press animation, haptic on confirm

---

## 6. User Flows

### Flow 1: New User Onboarding

```
Download App → Splash → Auth (Apple/Google/Email) → 
Onboarding Screen 1 (Welcome) → Screen 2 (Photo Permission) →
Screen 3 (AI Preview) → Screen 4 (Notifications) → 
Screen 5 (First Memory) → Home Tab
```

**Time estimate:** 90 seconds
**Drop-off risks:** Photo permission screen (mitigate with explanation, granular control)

### Flow 2: Daily Engagement (Returning User)

```
Open App → Splash (skippable) → Home → Today's Memory →
Scroll feed → Explore → See a collection →
Watch a Replay → Share → Return to Home
```

**Time estimate:** 3-7 minutes
**Key metric:** % who watch a Replay each session

### Flow 3: Search & Discovery

```
Open App → Explore Tab → Natural Language Search →
"beach trips 2023" → Results grid → Tap memory →
Full-screen viewer → Swipe through results →
Save to Collection → Share
```

**Edge Case:** Typo in search → fuzzy matching, suggest corrections

### Flow 4: Generate a Story

```
Open App → Replay Tab → "Generate New" →
Select type (Trip / Month / Year / Custom) →
Select photos (AI pre-selects) or accept AI choices →
Customize title, music, style →
Generate (loading state with preview) →
Watch → Share / Save
```

**Edge Case:** Too few photos → "We need at least 20 photos for a story. Here's a mini version."

### Flow 5: Social Sharing

```
Open any memory/story → Share button →
Share Sheet (native iOS/Android) →
Options: Instagram, TikTok, Messages, WhatsApp, Save Video →
Optional: "Made with Life Replay" watermark (toggleable, premium removes) →
Share → Return to app
```

**Privacy:** Shared content contains zero metadata. No location, no face data.

---

## 7. AI Pipeline

### 7.1 Architecture Overview

```
[Photo Library] → [On-Device Analysis] → [Supabase Storage] → [Server-side AI Pipeline]
                                                                        ↓
[Semantic Search DB] ← [Embeddings] ← [GPT-4 Vision Analysis] ← [Image/Video Queue]
       ↓
[Story Engine] → [Timeline Engine] → [Movie Generator] → [Output Storage]
```

### 7.2 Processing Stages

#### Stage 1: Ingestion (On-Device)
- Scan photo library using OS APIs (PHAsset on iOS, ContentResolver on Android)
- Extract metadata: date, location, camera info
- Generate thumbnail (1080px longest edge)
- Calculate perceptual hash (for deduplication)
- Upload to Supabase Storage (background, chunked, resumable)
- Throttle: max 100 photos/minute to preserve battery

#### Stage 2: Analysis (Server-side)

**a) Vision Analysis (GPT-4o / Claude Vision)**
For each image:
```json
{
  "scene_type": "sunset" | "food" | "portrait" | "landscape" | "city" | "pet" | ...,
  "objects_detected": ["beach", "umbrella", "ocean", "chair"],
  "people_count": 2,
  "emotions": ["happy", "excited"],
  "weather": "sunny",
  "time_of_day": "evening",
  "quality_score": 0.85,
  "aesthetic_score": 0.72,
  "is_screenshot": false,
  "text_detected": null,
  "landmark": null
}
```

**b) Face Recognition Pipeline**
- Detect faces using embedding model (FaceNet / ArcFace)
- Cluster similar faces (DBSCAN or hierarchical clustering)
- Propose names from contact list / prior labels
- Allow user to confirm or rename
- Track face frequency over time (who appears most, who disappeared)

**c) Location Clustering**
- Reverse geocode coordinates → city, country, place name
- Cluster geo points → trip detection (distance + time heuristics)
- Label trips: "Hawaii 2023", "Weekend in Portland"
- Calculate travel patterns (home location, frequent destinations)

**d) Temporal Analysis**
- Detect events: time-clustered photo bursts
- Label events: "Birthday", "Wedding", "Graduation", "Concert"
- Calculate "best photo per event" (aesthetic score + people count + uniqueness)
- Build timeline: chronological graph of events

**e) Relationship Analysis**
- For each detected person:
  - First and last appearance
  - Frequency over time
  - Co-occurrence with other people
  - Location overlap
  - Activity types (eating together, traveling, celebrations)
- Detect life events: "You met Sarah in June 2021", "You stopped seeing Alex after 2022"

#### Stage 3: Story Generation

**Story Engine (GPT-4o / Claude)**
Input: event data + photo batch + user profile
Output: structured story

```json
{
  "title": "A Weekend in Portland",
  "subtitle": "Coffee, bookshops, and unexpected rain",
  "scenes": [
    {
      "photos": ["img_001.jpg", "img_002.jpg"],
      "narration": "You arrived on a drizzly Friday afternoon. The city smelled like wet pine and roasting coffee.",
      "mood": "serene",
      "music_vibe": "acoustic folk"
    }
  ],
  "overall_mood": "nostalgic",
  "highlight_photo": "img_005.jpg",
  "fun_fact": "You visited 7 coffee shops in 48 hours.",
  "emotion_score": 0.88
}
```

**Movie Generator**
- Select best photos/videos from event
- Determine optimal pacing (1 photo per 2-3 seconds, video at normal speed)
- Select background music (AI-composed or licensed library)
- Crossfade transitions
- Optional AI voiceover (ElevenLabs integration)
- Add typography overlays for narration
- Render video (server-side FFmpeg / cloud rendering)
- Output: MP4 (1080p, 30fps)
- Duration: 30s-3min

### 7.3 Semantic Search

- Generate embeddings using `text-embedding-3-large` for:
  - Photo captions (AI-generated)
  - Object labels
  - Scene descriptions
  - People names
  - Location names
  - Event titles
- Store in `pgvector` for similarity search
- Query: convert user search text to embedding, cosine similarity search
- Hybrid search: combine with metadata filters (date, person, location)

### 7.4 Processing Pipeline Architecture

```
┌─────────────────────────────────────────────────────────────┐
│                     Queue System (Supabase Queue)            │
├──────────────┬──────────────┬──────────────┬────────────────┤
│  Ingestion   │  Vision      │  Face        │  Story         │
│  Queue       │  Analysis    │  Clustering  │  Generation    │
│              │  Queue       │  Queue       │  Queue         │
├──────────────┼──────────────┼──────────────┼────────────────┤
│  Priority:   │  Priority:   │  Priority:   │  Priority:     │
│  HIGH        │  MEDIUM      │  LOW         │  ON_DEMAND     │
│  (new photos)│  (process)   │  (nightly)   │  (user action) │
└──────────────┴──────────────┴──────────────┴────────────────┘
```

### 7.5 Cost Optimization

- Tier 1: On-device (free). Metadata extraction, thumbnail generation, basic face detection.
- Tier 2: Batch server (cheap). Embedding generation, clustering, deduplication.
- Tier 3: Vision API (expensive). For premium users only, or daily quota for free.
- Rate limit: 500 images/day free tier, 5000/day premium.

### 7.6 Caching & Deduplication

- Perceptual hash store: skip re-processing identical photos
- Embedding cache: reuse embeddings for same photo in multiple contexts
- Result cache: story templates cached for 7 days, regenerated weekly
- Dedup across imports: same photo from Google Photos + iCloud = 1 copy

---

## 8. Database Schema

### 8.1 Core Tables

```sql
-- ============================================
-- USER & AUTH
-- ============================================

CREATE TABLE user_profiles (
  id UUID PRIMARY KEY REFERENCES auth.users(id),
  display_name TEXT,
  avatar_url TEXT,
  timezone TEXT DEFAULT 'UTC',
  onboarding_completed BOOLEAN DEFAULT FALSE,
  created_at TIMESTAMPTZ DEFAULT NOW(),
  last_active_at TIMESTAMPTZ DEFAULT NOW(),
  preferences JSONB DEFAULT '{}',
  subscription_tier TEXT DEFAULT 'free' CHECK (subscription_tier IN ('free', 'premium', 'lifetime')),
  subscription_expires_at TIMESTAMPTZ,
  home_location GEOGRAPHY(POINT),  -- detected home address
  analysis_status TEXT DEFAULT 'pending' CHECK (analysis_status IN ('pending', 'processing', 'completed', 'failed')),
  data_size_bytes BIGINT DEFAULT 0,
  onboarded_at TIMESTAMPTZ
);

CREATE INDEX idx_user_profiles_last_active ON user_profiles(last_active_at DESC);

-- ============================================
-- MEDIA (PHOTOS & VIDEOS)
-- ============================================

CREATE TABLE media (
  id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
  user_id UUID NOT NULL REFERENCES user_profiles(id) ON DELETE CASCADE,
  original_filename TEXT,
  storage_path TEXT NOT NULL,  -- Supabase Storage path
  thumbnail_path TEXT,          -- 1080px thumbnail
  preview_path TEXT,            -- 400px preview
  media_type TEXT NOT NULL CHECK (media_type IN ('photo', 'video', 'live_photo', 'screenshot')),
  width INT,
  height INT,
  file_size BIGINT,
  duration_ms INT,              -- for videos
  content_type TEXT,            -- MIME type
  created_at TIMESTAMPTZ DEFAULT NOW(),
  taken_at TIMESTAMPTZ,         -- original photo timestamp (from EXIF)
  taken_at_timezone TEXT,
  latitude DECIMAL(10, 7),
  longitude DECIMAL(10, 7),
  location_name TEXT,           -- reverse geocoded
  city TEXT,
  country TEXT,
  timezone_location TEXT,
  orientation INT DEFAULT 1,    -- EXIF orientation
  md5_hash TEXT,                -- for deduplication
  perceptual_hash TEXT,         -- for near-duplicate detection
  is_favorite BOOLEAN DEFAULT FALSE,
  is_archived BOOLEAN DEFAULT FALSE,
  is_deleted BOOLEAN DEFAULT FALSE,
  deleted_at TIMESTAMPTZ,
  processing_status TEXT DEFAULT 'pending' CHECK (processing_status IN ('pending', 'processing', 'completed', 'failed')),
  processing_attempts INT DEFAULT 0,
  last_processed_at TIMESTAMPTZ
);

CREATE INDEX idx_media_user_taken ON media(user_id, taken_at DESC);
CREATE INDEX idx_media_user_location ON media(user_id) WHERE latitude IS NOT NULL;
CREATE INDEX idx_media_user_favorites ON media(user_id, is_favorite) WHERE is_favorite = TRUE;
CREATE INDEX idx_media_user_deleted ON media(user_id, is_deleted) WHERE is_deleted = FALSE;
CREATE INDEX idx_media_perceptual_hash ON media(user_id, md5_hash);

-- ============================================
-- AI ANALYSIS RESULTS
-- ============================================

CREATE TABLE media_analysis (
  id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
  media_id UUID NOT NULL REFERENCES media(id) ON DELETE CASCADE,
  user_id UUID NOT NULL REFERENCES user_profiles(id) ON DELETE CASCADE,
  scene_type TEXT,               -- sunset, food, portrait, landscape, city, etc.
  scene_subtype TEXT,
  aesthetic_score REAL CHECK (aesthetic_score >= 0 AND aesthetic_score <= 1),
  quality_score REAL CHECK (quality_score >= 0 AND quality_score <= 1),
  emotion TEXT,                  -- happy, sad, excited, serene, etc.
  weather TEXT,                  -- sunny, cloudy, rainy, snowy, etc.
  time_of_day TEXT,              -- morning, afternoon, evening, night
  season TEXT,                   -- spring, summer, fall, winter
  objects_detected JSONB,       -- ["beach", "umbrella", "ocean"]
  colors JSONB,                  -- dominant colors
  landmark TEXT,                 -- detected landmark name
  is_blurry BOOLEAN DEFAULT FALSE,
  is_screenshot BOOLEAN DEFAULT FALSE,
  people_count INT DEFAULT 0,
  description TEXT,              -- AI-generated alt text
  caption TEXT,                  -- AI-generated poetic caption
  tags TEXT[],                  -- auto-generated tags
  embedding vector(1536),        -- pgvector for semantic search
  analyzed_at TIMESTAMPTZ DEFAULT NOW(),
  model_version TEXT
);

CREATE INDEX idx_media_analysis_media ON media_analysis(media_id);
CREATE INDEX idx_media_analysis_user_scene ON media_analysis(user_id, scene_type);
CREATE INDEX idx_media_analysis_embedding ON media_analysis USING ivfflat (embedding vector_cosine_ops) WITH (lists = 100);
CREATE INDEX idx_media_analysis_user_tags ON media_analysis USING gin(tags);

-- ============================================
-- PEOPLE / FACES
-- ============================================

CREATE TABLE people (
  id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
  user_id UUID NOT NULL REFERENCES user_profiles(id) ON DELETE CASCADE,
  name TEXT,                     -- user-provided or AI-suggested
  name_proposed_by_ai TEXT,      -- AI suggestion from contacts
  face_embedding vector(512),    -- for clustering
  cover_photo_id UUID REFERENCES media(id),
  first_seen_at TIMESTAMPTZ,
  last_seen_at TIMESTAMPTZ,
  photo_count INT DEFAULT 0,
  is_favorite BOOLEAN DEFAULT FALSE,
  relationship TEXT,             -- friend, family, partner, colleague
  notes TEXT,
  created_at TIMESTAMPTZ DEFAULT NOW()
);

CREATE INDEX idx_people_user ON people(user_id);
CREATE INDEX idx_people_face ON people USING ivfflat (face_embedding vector_cosine_ops) WITH (lists = 100);

CREATE TABLE media_people (
  id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
  media_id UUID NOT NULL REFERENCES media(id) ON DELETE CASCADE,
  person_id UUID NOT NULL REFERENCES people(id) ON DELETE CASCADE,
  user_id UUID NOT NULL REFERENCES user_profiles(id) ON DELETE CASCADE,
  face_bounding_box JSONB,      -- x, y, width, height
  confidence REAL,
  created_at TIMESTAMPTZ DEFAULT NOW(),
  UNIQUE(media_id, person_id)
);

CREATE INDEX idx_media_people_media ON media_people(media_id);
CREATE INDEX idx_media_people_person ON media_people(person_id);
CREATE INDEX idx_media_people_user ON media_people(user_id);

-- ============================================
-- LOCATIONS & TRIPS
-- ============================================

CREATE TABLE trips (
  id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
  user_id UUID NOT NULL REFERENCES user_profiles(id) ON DELETE CASCADE,
  title TEXT,                    -- AI-generated: "Hawaii 2023"
  description TEXT,              -- AI-generated summary
  cover_photo_id UUID REFERENCES media(id),
  start_date TIMESTAMPTZ,
  end_date TIMESTAMPTZ,
  countries TEXT[],              -- countries visited
  cities TEXT[],                 -- cities visited
  photo_count INT DEFAULT 0,
  total_distance_km REAL,
  transportation TEXT,           -- detected: flight, road trip, etc.
  mood TEXT,
  story_generated BOOLEAN DEFAULT FALSE,
  movie_generated BOOLEAN DEFAULT FALSE,
  created_at TIMESTAMPTZ DEFAULT NOW()
);

CREATE INDEX idx_trips_user ON trips(user_id);

CREATE TABLE trip_locations (
  id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
  trip_id UUID NOT NULL REFERENCES trips(id) ON DELETE CASCADE,
  media_id UUID REFERENCES media(id),
  latitude DECIMAL(10, 7) NOT NULL,
  longitude DECIMAL(10, 7) NOT NULL,
  location_name TEXT,
  timestamp TIMESTAMPTZ,
  order_index INT,
  loc POINT GENERATED ALWAYS AS (POINT(longitude, latitude)) STORED
);

-- ============================================
-- EVENTS (AI-DETECTED)
-- ============================================

CREATE TABLE events (
  id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
  user_id UUID NOT NULL REFERENCES user_profiles(id) ON DELETE CASCADE,
  title TEXT,                    -- AI-generated: "Sarah's Birthday", "Beach Day"
  event_type TEXT,               -- birthday, wedding, concert, trip, holiday, celebration, casual
  description TEXT,
  cover_photo_id UUID REFERENCES media(id),
  start_date TIMESTAMPTZ NOT NULL,
  end_date TIMESTAMPTZ NOT NULL,
  location_name TEXT,
  city TEXT,
  country TEXT,
  photo_count INT DEFAULT 0,
  people_ids UUID[],
  mood TEXT,
  importance INT CHECK (importance >= 1 AND importance <= 5), -- AI-calculated importance
  story_generated BOOLEAN DEFAULT FALSE,
  movie_generated BOOLEAN DEFAULT FALSE,
  created_at TIMESTAMPTZ DEFAULT NOW()
);

CREATE INDEX idx_events_user_date ON events(user_id, start_date DESC);
CREATE INDEX idx_events_user_type ON events(user_id, event_type);

CREATE TABLE event_media (
  event_id UUID NOT NULL REFERENCES events(id) ON DELETE CASCADE,
  media_id UUID NOT NULL REFERENCES media(id) ON DELETE CASCADE,
  user_id UUID NOT NULL REFERENCES user_profiles(id) ON DELETE CASCADE,
  is_highlight BOOLEAN DEFAULT FALSE,
  order_index INT,
  PRIMARY KEY (event_id, media_id)
);

-- ============================================
-- COLLECTIONS (USER-CREATED)
-- ============================================

CREATE TABLE collections (
  id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
  user_id UUID NOT NULL REFERENCES user_profiles(id) ON DELETE CASCADE,
  title TEXT NOT NULL,
  description TEXT,
  cover_photo_id UUID REFERENCES media(id),
  is_ai_generated BOOLEAN DEFAULT FALSE,
  collection_type TEXT DEFAULT 'user' CHECK (collection_type IN ('user', 'ai_trip', 'ai_person', 'ai_mood', 'ai_season', 'ai_milestone')),
  created_at TIMESTAMPTZ DEFAULT NOW(),
  updated_at TIMESTAMPTZ DEFAULT NOW()
);

CREATE INDEX idx_collections_user ON collections(user_id);

CREATE TABLE collection_media (
  collection_id UUID NOT NULL REFERENCES collections(id) ON DELETE CASCADE,
  media_id UUID NOT NULL REFERENCES media(id) ON DELETE CASCADE,
  user_id UUID NOT NULL REFERENCES user_profiles(id) ON DELETE CASCADE,
  added_at TIMESTAMPTZ DEFAULT NOW(),
  order_index INT,
  PRIMARY KEY (collection_id, media_id)
);

-- ============================================
-- REPLAYS (STORIES, MOVIES, RECAPS)
-- ============================================

CREATE TABLE replays (
  id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
  user_id UUID NOT NULL REFERENCES user_profiles(id) ON DELETE CASCADE,
  title TEXT NOT NULL,
  replay_type TEXT NOT NULL CHECK (replay_type IN ('story', 'movie', 'monthly', 'yearly', 'life_summary', 'trip', 'person', 'custom')),
  description TEXT,
  cover_photo_id UUID REFERENCES media(id),
  storage_path TEXT,              -- for generated movies (MP4)
  thumbnail_path TEXT,
  duration_ms INT,
  music_style TEXT,
  narration_enabled BOOLEAN DEFAULT FALSE,
  narration_voice TEXT,
  scenes JSONB,                  -- structured scenes data
  mood TEXT,
  emotion_score REAL,
  fun_facts JSONB,               -- ["You visited 7 coffee shops"]
  is_public BOOLEAN DEFAULT FALSE,
  share_count INT DEFAULT 0,
  view_count INT DEFAULT 0,
  is_featured BOOLEAN DEFAULT FALSE,  -- shown on home
  generated_at TIMESTAMPTZ DEFAULT NOW(),
  story_start_date TIMESTAMPTZ,
  story_end_date TIMESTAMPTZ,
  people_included UUID[],
  locations_included TEXT[],
  created_at TIMESTAMPTZ DEFAULT NOW()
);

CREATE INDEX idx_replays_user ON replays(user_id, generated_at DESC);
CREATE INDEX idx_replays_user_type ON replays(user_id, replay_type);
CREATE INDEX idx_replays_featured ON replays(user_id, is_featured) WHERE is_featured = TRUE;

-- ============================================
-- ACHIEVEMENTS
-- ============================================

CREATE TABLE achievements (
  id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
  user_id UUID NOT NULL REFERENCES user_profiles(id) ON DELETE CASCADE,
  achievement_key TEXT NOT NULL,  -- e.g., 'early_adopter', 'ten_k_photos'
  title TEXT NOT NULL,
  description TEXT,
  icon_url TEXT,
  rarity TEXT CHECK (rarity IN ('common', 'rare', 'epic', 'legendary')),
  unlocked_at TIMESTAMPTZ,
  progress_current INT DEFAULT 0,
  progress_max INT,
  metadata JSONB,
  UNIQUE(user_id, achievement_key)
);

CREATE INDEX idx_achievements_user ON achievements(user_id);

-- ============================================
-- USER ACTIVITY (for feed)
-- ============================================

CREATE TABLE user_activity (
  id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
  user_id UUID NOT NULL REFERENCES user_profiles(id) ON DELETE CASCADE,
  activity_type TEXT NOT NULL,  -- 'memory_viewed', 'story_generated', 'share', 'achievement_unlocked'
  reference_type TEXT,           -- 'media', 'replay', 'achievement'
  reference_id UUID,
  metadata JSONB,
  created_at TIMESTAMPTZ DEFAULT NOW()
);

CREATE INDEX idx_user_activity_user ON user_activity(user_id, created_at DESC);

-- ============================================
-- SUBSCRIPTIONS
-- ============================================

CREATE TABLE subscriptions (
  id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
  user_id UUID NOT NULL REFERENCES user_profiles(id) ON DELETE CASCADE UNIQUE,
  platform TEXT NOT NULL CHECK (platform IN ('app_store', 'play_store', 'web')),
  product_id TEXT NOT NULL,
  original_transaction_id TEXT UNIQUE,
  status TEXT NOT NULL CHECK (status IN ('active', 'expired', 'cancelled', 'trial')),
  tier TEXT NOT NULL CHECK (tier IN ('premium', 'lifetime')),
  current_period_start TIMESTAMPTZ,
  current_period_end TIMESTAMPTZ,
  trial_end TIMESTAMPTZ,
  auto_renew BOOLEAN DEFAULT TRUE,
  created_at TIMESTAMPTZ DEFAULT NOW(),
  updated_at TIMESTAMPTZ DEFAULT NOW()
);

-- ============================================
-- DAILY MEMORY QUEUE (for Today's Memory)
-- ============================================

CREATE TABLE daily_memories (
  id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
  user_id UUID NOT NULL REFERENCES user_profiles(id) ON DELETE CASCADE,
  media_id UUID REFERENCES media(id),
  event_id UUID REFERENCES events(id),
  memory_date DATE NOT NULL,      -- the date this is shown
  source_year INT,                -- which year it's from
  memory_type TEXT CHECK (memory_type IN ('on_this_day', 'ai_pick', 'milestone', 'friend_anniversary')),
  is_seen BOOLEAN DEFAULT FALSE,
  is_dismissed BOOLEAN DEFAULT FALSE,
  is_saved BOOLEAN DEFAULT FALSE,
  caption TEXT,
  created_at TIMESTAMPTZ DEFAULT NOW(),
  UNIQUE(user_id, memory_date)
);

CREATE INDEX idx_daily_memories_user_date ON daily_memories(user_id, memory_date);
CREATE INDEX idx_daily_memories_unseen ON daily_memories(user_id, memory_date, is_seen) WHERE is_seen = FALSE;

-- ============================================
-- SHARED MEMORIES
-- ============================================

CREATE TABLE shared_memories (
  id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
  user_id UUID NOT NULL REFERENCES user_profiles(id) ON DELETE CASCADE,
  replay_id UUID REFERENCES replays(id),
  share_type TEXT NOT NULL CHECK (share_type IN ('link', 'social', 'export')),
  platform TEXT,                  -- instagram, tiktok, etc.
  external_url TEXT,
  expires_at TIMESTAMPTZ,
  view_count INT DEFAULT 0,
  created_at TIMESTAMPTZ DEFAULT NOW()
);

-- ============================================
-- ANALYTICS / TELEMETRY (privacy-preserving)
-- ============================================

CREATE TABLE analytics_events (
  id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
  user_id UUID NOT NULL REFERENCES user_profiles(id) ON DELETE CASCADE,
  event_name TEXT NOT NULL,
  screen TEXT,
  properties JSONB,
  device_info JSONB,
  created_at TIMESTAMPTZ DEFAULT NOW()
);

CREATE INDEX idx_analytics_user_event ON analytics_events(user_id, event_name);
CREATE INDEX idx_analytics_event_date ON analytics_events(created_at);
```

### 8.2 Row Level Security (RLS) Policies

```sql
-- All tables use RLS. Example for media:
ALTER TABLE media ENABLE ROW LEVEL SECURITY;

CREATE POLICY media_user_isolation ON media
  USING (user_id = auth.uid());

-- Agents (future shared accounts) get different policies.
-- Deleted media is soft-deleted and hidden.
CREATE POLICY media_hide_deleted ON media
  USING (is_deleted = FALSE);
```

---

## 9. API Design

### 9.1 Base URL

```
Production:  https://api.lifereplay.app/v1
Staging:     https://api.staging.lifereplay.app/v1
Local:       http://localhost:54321/v1
```

### 9.2 Authentication

All requests require `Authorization: Bearer <supabase_jwt>` header.

### 9.3 Endpoints

#### Media

```
POST   /api/media/upload              — Upload photo/video
POST   /api/media/import              — Import from cloud (Google Photos, iCloud)
GET    /api/media                     — List media (paginated, filterable)
GET    /api/media/:id                 — Get media details
GET    /api/media/:id/download        — Get download URL (signed)
PATCH  /api/media/:id                 — Update media metadata
DELETE /api/media/:id                 — Soft delete
POST   /api/media/:id/favorite        — Toggle favorite
POST   /api/media/:id/hide            — Hide from memories
POST   /api/media/batch               — Batch operations
```

**Query Parameters for GET /api/media:**
```
?page=1&per_page=50
&sort=taken_at_desc               | taken_at_asc | created_at_desc
&year=2023                        — Filter by year
&month=6                          — Filter by month (1-12)
&type=photo|video                 — Filter by media type
&person_id=uuid                   — Filter by person
&location=city                    — Filter by location
&tag=sunset                       — Filter by tag
&collection_id=uuid               — Filter by collection
&favorites=true                   — Only favorites
&search=beach                     — Natural language search
&start_date=2023-01-01            — Date range start
&end_date=2023-12-31              — Date range end
```

#### Events

```
GET    /api/events                    — List events
GET    /api/events/:id                — Get event details
PATCH  /api/events/:id                — Edit event (title, cover)
POST   /api/events/:id/generate_story — Generate story for event
POST   /api/events/:id/generate_movie — Generate movie for event
```

#### People

```
GET    /api/people                    — List detected people
GET    /api/people/:id                — Get person details
PATCH  /api/people/:id                — Edit name, relationship, favorite
GET    /api/people/:id/media          — Get photos of this person
POST   /api/people/:id/merge          — Merge duplicate people
POST   /api/people/:id/rename         — Rename (with AI suggestions)
```

#### Trips

```
GET    /api/trips                     — List trips
GET    /api/trips/:id                 — Get trip details
PATCH  /api/trips/:id                 — Edit trip
POST   /api/trips/:id/generate_story  — Generate story
POST   /api/trips/:id/generate_movie  — Generate movie
```

#### Collections

```
GET    /api/collections               — List collections
POST   /api/collections               — Create collection
GET    /api/collections/:id           — Get collection
PATCH  /api/collections/:id           — Update collection
DELETE /api/collections/:id           — Delete collection
POST   /api/collections/:id/media     — Add media to collection
DELETE /api/collections/:id/media/:mid — Remove from collection
```

#### Replays

```
GET    /api/replays                   — List replays
GET    /api/replays/:id               — Get replay details
POST   /api/replays/generate          — Generate new replay
DELETE /api/replays/:id               — Delete replay
POST   /api/replays/:id/share         — Create share link
POST   /api/replays/:id/export        — Export as video
```

**POST /api/replays/generate Body:**
```json
{
  "type": "story" | "movie" | "monthly" | "yearly" | "trip" | "person" | "life_summary",
  "reference_id": "uuid",         // trip_id, person_id, or null
  "time_range": {
    "start": "2023-01-01",
    "end": "2023-12-31"
  },
  "options": {
    "music_style": "acoustic",
    "narration": false,
    "duration_preference": "short" | "medium" | "long",
    "include_people": ["uuid"],
    "exclude_people": ["uuid"]
  }
}
```

#### Search

```
GET    /api/search?q=query          — Full-text + semantic search
```

Response:
```json
{
  "results": [
    {
      "type": "media" | "event" | "person" | "trip" | "collection",
      "id": "uuid",
      "title": "string",
      "subtitle": "string",
      "thumbnail": "url",
      "date": "2023-06-15",
      "relevance": 0.95
    }
  ],
  "suggestions": ["beach", "sunset", "portland"]
}
```

#### Map

```
GET    /api/map/clusters             — Photo clusters for map view
GET    /api/map/trips                — Trip routes for map
GET    /api/map/heatmap              — Heatmap data
```

#### Timeline

```
GET    /api/timeline                 — Full timeline (grouped by year/month)
GET    /api/timeline/:year           — Specific year
```

#### Daily Memory

```
GET    /api/daily-memory/today       — Today's featured memory
POST   /api/daily-memory/today/dismiss  — Dismiss today's memory
POST   /api/daily-memory/today/save     — Save today's memory
```

#### Stats

```
GET    /api/stats/life               — Life statistics overview
GET    /api/stats/yearly/:year       — Year in review stats
GET    /api/stats/people             — People statistics
GET    /api/stats/travel             — Travel statistics
```

#### Achievements

```
GET    /api/achievements             — List all achievements (with progress)
GET    /api/achievements/recent      — Recently unlocked
```

#### User

```
GET    /api/user/profile             — Get profile
PATCH  /api/user/profile             — Update profile
POST   /api/user/export              — Export all data
DELETE /api/user/data                — Delete all data
POST   /api/user/reanalyze           — Re-run AI analysis
```

### 9.4 WebSocket Events (Supabase Realtime)

```
channel: user:{user_id}

Events:
- media.uploaded        — New media processed
- analysis.completed    — AI analysis done for batch
- story.generated       — New replay available
- daily_memory.ready    — Today's memory is ready
- achievement.unlocked  — Badge earned
- processing.progress   — Progress percentage update
```

### 9.5 Rate Limiting

| Tier | Endpoint Group | Limit |
|------|---------------|-------|
| Free | Search | 30/min |
| Free | Generate | 5/day |
| Free | All others | 100/min |
| Premium | Search | 100/min |
| Premium | Generate | 30/day |
| Premium | All others | 300/min |

---

## 10. Design System

### 10.1 Design Philosophy

Life Replay follows what we call **"Emotional Minimalism"** — every pixel serves the emotional experience. The design is minimal, but never cold. It uses warmth, depth, and motion to create feeling.

**Design principles:**
1. **Content is king** — photos and videos are always the hero. UI recedes.
2. **Dark by default** — the default theme is dark to make photos "pop" like they do in a dark theater. Light mode is secondary.
3. **Cinematic framing** — widescreen ratios, letterboxing, and generous negative space evoke film.
4. **Typography as emotion** — large, expressive typography sets mood before you see a photo.
5. **Depth through light** — subtle gradients, glow effects, and layered shadows create a sense of physical depth.

### 10.2 Color Palette (OKLCH)

```css
:root {
  /* === DARK MODE (DEFAULT) === */
  /* Backgrounds */
  --color-bg-primary: oklch(0.07 0.01 280);         /* Near-black with subtle purple tint */
  --color-bg-secondary: oklch(0.12 0.015 280);       /* Slightly lighter card bg */
  --color-bg-tertiary: oklch(0.16 0.02 280);         /* Elevated surfaces */
  --color-bg-elevated: oklch(0.20 0.025 280);        /* Modals, sheets */
  
  /* Surface (glass) */
  --color-glass-bg: oklch(0.15 0.02 280 / 0.6);
  --color-glass-border: oklch(0.25 0.03 280 / 0.2);
  --color-glass-shadow: oklch(0 0 0 / 0.3);
  
  /* Text */
  --color-text-primary: oklch(0.93 0.01 280);        /* Near-white */
  --color-text-secondary: oklch(0.65 0.03 280);      /* Muted */
  --color-text-tertiary: oklch(0.45 0.03 280);       /* Very muted */
  --color-text-on-dark: oklch(0.93 0.01 280);        /* For dark bg */
  --color-text-on-light: oklch(0.10 0.02 280);       /* For light bg */
  
  /* Accent */
  --color-accent: oklch(0.65 0.2 340);               /* Rose/pink - warm, emotional */
  --color-accent-hover: oklch(0.70 0.22 340);
  --color-accent-muted: oklch(0.65 0.2 340 / 0.15);
  --color-accent-subtle: oklch(0.65 0.2 340 / 0.3);
  
  /* Semantic */
  --color-success: oklch(0.60 0.15 160);             /* Green */
  --color-warning: oklch(0.65 0.15 85);              /* Amber */
  --color-error: oklch(0.55 0.20 30);                /* Red */
  --color-info: oklch(0.60 0.12 250);                /* Blue */
  
  /* Gradients */
  --gradient-hero: linear-gradient(
    135deg,
    oklch(0.65 0.2 340) 0%,
    oklch(0.60 0.15 280) 50%,
    oklch(0.55 0.1 240) 100%
  );
  --gradient-warm: linear-gradient(
    180deg,
    oklch(0.15 0.03 60) 0%,
    oklch(0.07 0.01 280) 100%
  );
  --gradient-card: linear-gradient(
    180deg,
    transparent 0%,
    oklch(0 0 0 / 0.6) 100%
  );
  
  /* Overlays */
  --color-overlay: oklch(0 0 0 / 0.4);
  --color-scrim: oklch(0 0 0 / 0.6);
  
  /* Shadows */
  --shadow-sm: 0 1px 3px oklch(0 0 0 / 0.2);
  --shadow-md: 0 4px 12px oklch(0 0 0 / 0.3);
  --shadow-lg: 0 8px 30px oklch(0 0 0 / 0.4);
  --shadow-xl: 0 20px 60px oklch(0 0 0 / 0.5);
  --shadow-glow: 0 0 30px oklch(0.65 0.2 340 / 0.15);
  
  /* Borders */
  --border-subtle: 1px solid oklch(0.25 0.02 280 / 0.3);
  --border-default: 1px solid oklch(0.35 0.03 280 / 0.3);
}

[data-theme="light"] {
  --color-bg-primary: oklch(0.95 0.01 280);          /* Off-white */
  --color-bg-secondary: oklch(0.90 0.015 280);
  --color-bg-tertiary: oklch(0.85 0.02 280);
  --color-bg-elevated: oklch(0.80 0.025 280);
  
  --color-text-primary: oklch(0.10 0.02 280);
  --color-text-secondary: oklch(0.40 0.03 280);
  --color-text-tertiary: oklch(0.55 0.03 280);
  
  --color-glass-bg: oklch(0.85 0.02 280 / 0.6);
  --color-glass-border: oklch(0.75 0.03 280 / 0.2);
  --color-glass-shadow: oklch(0 0 0 / 0.08);
  
  --color-accent: oklch(0.55 0.22 340);               /* Slightly darker rose for light */
  --color-accent-hover: oklch(0.50 0.24 340);
  --color-accent-muted: oklch(0.55 0.22 340 / 0.1);
  
  --shadow-sm: 0 1px 3px oklch(0 0 0 / 0.06);
  --shadow-md: 0 4px 12px oklch(0 0 0 / 0.08);
  --shadow-lg: 0 8px 30px oklch(0 0 0 / 0.1);
  --shadow-xl: 0 20px 60px oklch(0 0 0 / 0.12);
  
  --border-subtle: 1px solid oklch(0.25 0.02 280 / 0.1);
  --border-default: 1px solid oklch(0.35 0.03 280 / 0.15);
}
```

### 10.3 Typography

```css
/* Font family stack */
--font-display: 'Clash Display', 'SF Pro Display', 'Helvetica Neue', sans-serif;
--font-body: 'Inter', 'SF Pro Text', 'Helvetica Neue', sans-serif;
--font-mono: 'JetBrains Mono', 'SF Mono', monospace;

/* Type scale (modular scale 1.2 - minor third) */
--text-xs: 0.75rem;      /* 12px */
--text-sm: 0.875rem;     /* 14px */
--text-base: 1rem;       /* 16px */
--text-lg: 1.125rem;     /* 18px */
--text-xl: 1.25rem;      /* 20px */
--text-2xl: 1.5rem;      /* 24px */
--text-3xl: 1.875rem;    /* 30px */
--text-4xl: 2.25rem;     /* 36px */
--text-5xl: 3rem;        /* 48px */
--text-6xl: 3.75rem;     /* 60px */
--text-7xl: 4.5rem;      /* 72px */

/* Line heights */
--leading-tight: 1.1;     /* Display */
--leading-normal: 1.5;    /* Body */
--leading-relaxed: 1.75;  /* Prose */
--leading-mono: 1.4;      /* Monospace */

/* Letter spacing */
--tracking-tight: -0.04em;   /* Display headlines */
--tracking-normal: -0.02em;  /* Large text */
--tracking-wide: 0.02em;     /* Body */
--tracking-wider: 0.05em;    /* Small uppercase */
```

### 10.4 Spacing Scale

```css
--space-1: 0.25rem;     /* 4px */
--space-2: 0.5rem;      /* 8px */
--space-3: 0.75rem;     /* 12px */
--space-4: 1rem;        /* 16px */
--space-5: 1.25rem;     /* 20px */
--space-6: 1.5rem;      /* 24px */
--space-8: 2rem;        /* 32px */
--space-10: 2.5rem;     /* 40px */
--space-12: 3rem;       /* 48px */
--space-16: 4rem;       /* 64px */
--space-20: 5rem;       /* 80px */
--space-24: 6rem;       /* 96px */
--space-32: 8rem;       /* 128px */
```

### 10.5 Border Radius

```css
--radius-none: 0;
--radius-sm: 4px;
--radius-md: 8px;
--radius-lg: 12px;
--radius-xl: 16px;
--radius-2xl: 24px;
--radius-full: 9999px;
```

### 10.6 Z-Index Scale

```css
--z-base: 0;
--z-dropdown: 10;
--z-sticky: 20;
--z-nav: 30;
--z-modal-backdrop: 40;
--z-modal: 50;
--z-toast: 60;
--z-tooltip: 70;
```

### 10.7 Shadows

```css
--shadow-sm: 0 1px 2px rgba(0, 0, 0, 0.05);
--shadow-md: 0 4px 6px -1px rgba(0, 0, 0, 0.1), 0 2px 4px -2px rgba(0, 0, 0, 0.1);
--shadow-lg: 0 10px 15px -3px rgba(0, 0, 0, 0.1), 0 4px 6px -4px rgba(0, 0, 0, 0.1);
--shadow-xl: 0 20px 25px -5px rgba(0, 0, 0, 0.1), 0 8px 10px -6px rgba(0, 0, 0, 0.1);
--shadow-glow: 0 0 20px rgba(255, 255, 255, 0.05);
```

### 10.8 Motion Tokens

```css
--ease-out-expo: cubic-bezier(0.19, 1, 0.22, 1);
--ease-out-quart: cubic-bezier(0.25, 0.46, 0.45, 0.94);
--ease-out-quint: cubic-bezier(0.22, 1, 0.36, 1);
--ease-in-out: cubic-bezier(0.65, 0, 0.35, 1);
--ease-spring: cubic-bezier(0.34, 1.56, 0.64, 1);

--duration-fast: 150ms;
--duration-normal: 300ms;
--duration-slow: 500ms;
--duration-reveal: 800ms;
--duration-cinematic: 1200ms;
```

### 10.9 Component Tokens

```css
/* Tab Bar */
--tab-bar-height: 56px;
--tab-bar-bg: var(--color-glass-bg);
--tab-bar-blur: 20px;

/* Navigation */
--nav-height: 64px;

/* Safe Areas */
--safe-top: env(safe-area-inset-top, 0px);
--safe-bottom: env(safe-area-inset-bottom, 0px);

/* Memory Card */
--card-radius: var(--radius-lg);
--card-overlay-gradient: linear-gradient(180deg, transparent 50%, rgba(0,0,0,0.8) 100%);
```

---

## 11. Animation System

### 11.1 Animation Principles

1. **Motion has meaning** — every animation communicates hierarchy, state, or narrative
2. **Spring-based physics** — natural-feeling transitions over linear or ease
3. **Staggered reveals** — elements never appear all at once
4. **Consistent duration** — micro-interactions: 150-300ms; screen transitions: 400-600ms; reveal sequences: 600-1200ms
5. **Reduced motion** — all animations must degrade gracefully

### 11.2 Animation Library

We use **Framer Motion** (imported as `motion/react`) for all animations.

```typescript
// Standard animation variants (defined once, used everywhere)
const animationVariants = {
  // Fade + Slide Up (for cards, items entering viewport)
  fadeSlideUp: {
    initial: { opacity: 0, y: 24 },
    animate: { opacity: 1, y: 0 },
    exit: { opacity: 0, y: -24 },
    transition: { duration: 0.5, ease: [0.19, 1, 0.22, 1] }
  },

  // Scale In (for hero elements, featured content)
  scaleIn: {
    initial: { opacity: 0, scale: 0.92 },
    animate: { opacity: 1, scale: 1 },
    transition: { duration: 0.6, ease: [0.19, 1, 0.22, 1] }
  },

  // Stagger Children (for grids, lists)
  staggerContainer: {
    animate: { transition: { staggerChildren: 0.06 } }
  },
  staggerItem: {
    initial: { opacity: 0, y: 20 },
    animate: { opacity: 1, y: 0 },
    transition: { duration: 0.4, ease: [0.19, 1, 0.22, 1] }
  },

  // Page Transition (full-screen transitions)
  pageTransition: {
    initial: { opacity: 0, scale: 1.02 },
    animate: { opacity: 1, scale: 1 },
    exit: { opacity: 0, scale: 0.98 },
    transition: { duration: 0.4, ease: [0.65, 0, 0.35, 1] }
  },

  // Card Flip (for stories)
  cardFlip: {
    initial: { rotateY: 90, opacity: 0 },
    animate: { rotateY: 0, opacity: 1 },
    transition: { duration: 0.5, ease: [0.19, 1, 0.22, 1] }
  },

  // Photo Details (shared element transitions)
  photoTransition: {
    type: "spring",
    stiffness: 300,
    damping: 30,
    mass: 1
  },

  // Pull to Refresh
  refreshSpring: {
    type: "spring",
    stiffness: 400,
    damping: 40
  },

  // Heart / Like Burst
  heartBurst: {
    scale: [1, 1.3, 1],
    transition: { duration: 0.3 }
  },

  // Number Count Up
  countUp: {
    initial: { opacity: 0, y: 20 },
    animate: { opacity: 1, y: 0 },
    transition: { duration: 0.6, ease: [0.19, 1, 0.22, 1] }
  }
};
```

### 11.3 Screen Transitions

| Transition | When | Duration | Curve |
|-----------|------|----------|-------|
| Tab Switch | Tab bar tap | 300ms | Ease out quart |
| Page Push | Navigate into detail | 400ms | Ease out expo |
| Modal Sheet | Settings, share | 400ms | Spring |
| Full-screen Story | Story tap | 500ms | Ease out expo |
| Photo Viewer | Photo tap | 300ms | Spring |
| Dismiss Back | Back/swipe down | 350ms | Ease in out |

### 11.4 Micro-interactions

| Element | Interaction | Animation | Duration |
|---------|-------------|-----------|----------|
| Button | Hover | Scale 1.02 + shadow deepen | 150ms |
| Button | Press | Scale 0.97 | 100ms |
| Card | Hover | Lift 4px + shadow intensify | 200ms |
| Card | Tap | Scale 0.98 quickly, then 1.0 | 200ms |
| Like button | Tap | Heart burst + color fill | 300ms |
| Toggle | Swipe | Knob slide with spring | 250ms |
| Pull to refresh | Drag | Custom icon rotation | Follows drag |
| Photo in grid | Tap | Expand from position (layoutId) | 400ms |
| Notification | Appearance | Slide down + bounce | 400ms |
| Toast | Appearance | Slide up + fade | 300ms |
| Progress | Update | Animated width | 300ms |

### 11.5 Shared Element Transitions (LayoutId)

Critical for premium feel: when a user taps a photo thumbnail, it should seamlessly expand into the full-screen viewer.

```tsx
// Grid thumbnail
<motion.div layoutId={`photo-${photo.id}`} />

// Full screen viewer  
<motion.div layoutId={`photo-${photo.id}`} />
```

This creates the "magical" expand/collapse effect used by Apple Photos and Arc Browser.

### 11.6 Scroll Animations

- **Parallax:** Photo and text layers move at different speeds (scroll 1x vs 0.7x vs 1.3x)
- **Fade on scroll:** Cards fade in as they enter viewport (`whileInView` with `once: true`)
- **Progress-driven:** Timeline scroll progress controls photo reveal
- **Sticky sections:** Certain sections pin while content scrolls (GSAP ScrollTrigger or Framer Motion `useScroll`)

---

## 12. Component Architecture

### 12.1 Folder Structure

```
src/
├── app/                          # Next.js App Router pages
│   ├── layout.tsx                # Root layout (providers, fonts)
│   ├── page.tsx                  # Home / redirect
│   ├── auth/
│   │   └── page.tsx              # Auth page
│   ├── onboarding/
│   │   └── page.tsx              # Onboarding flow (5 steps)
│   ├── (main)/                   # Authenticated routes group
│   │   ├── layout.tsx            # Main layout (tab bar, nav)
│   │   ├── home/
│   │   │   └── page.tsx          # Home tab
│   │   ├── explore/
│   │   │   ├── page.tsx          # Explore tab
│   │   │   ├── search/
│   │   │   │   └── page.tsx      # Search results
│   │   │   ├── collections/
│   │   │   │   └── [id]/
│   │   │   │       └── page.tsx  # Collection detail
│   │   │   ├── timeline/
│   │   │   │   └── page.tsx      # Timeline view
│   │   │   └── map/
│   │   │       └── page.tsx      # Interactive map
│   │   ├── replay/
│   │   │   ├── page.tsx          # Replays tab
│   │   │   ├── [id]/
│   │   │   │   └── page.tsx      # Replay viewer
│   │   │   └── generate/
│   │   │       └── page.tsx      # Generate replay flow
│   │   ├── memory/
│   │   │   └── [id]/
│   │   │       └── page.tsx      # Single memory viewer
│   │   ├── person/
│   │   │   └── [id]/
│   │   │       └── page.tsx      # Person detail
│   │   ├── trip/
│   │   │   └── [id]/
│   │   │       └── page.tsx      # Trip detail
│   │   └── profile/
│   │       ├── page.tsx          # Profile tab
│   │       ├── settings/
│   │       │   └── page.tsx      # Settings (modal sheet)
│   │       └── subscription/
│   │           └── page.tsx      # Subscription management
│   └── share/
│       └── [token]/
│           └── page.tsx          # Shared memory (public)
│
├── components/
│   ├── ui/                       # Primitive UI components
│   │   ├── Button.tsx
│   │   ├── Card.tsx
│   │   ├── Modal.tsx
│   │   ├── Sheet.tsx             # Bottom sheet
│   │   ├── Toast.tsx
│   │   ├── Skeleton.tsx          # Loading skeleton
│   │   ├── Avatar.tsx
│   │   ├── Badge.tsx
│   │   ├── Toggle.tsx
│   │   ├── ProgressBar.tsx
│   │   ├── Tooltip.tsx
│   │   └── IconButton.tsx
│   │
│   ├── layout/                   # Layout components
│   │   ├── TabBar.tsx
│   │   ├── NavigationBar.tsx
│   │   ├── PageContainer.tsx
│   │   ├── SafeArea.tsx
│   │   └── GradientBackground.tsx
│   │
│   ├── memory/                   # Memory-specific components
│   │   ├── MemoryCard.tsx         # Single memory card
│   │   ├── MemoryGrid.tsx         # Photo grid (masonry)
│   │   ├── MemoryViewer.tsx       # Full-screen viewer
│   │   ├── MemorySwiper.tsx       # Swipeable memory stack
│   │   ├── TodayMemory.tsx        # Today's memory hero
│   │   ├── DayStack.tsx           # "This day years ago" stack
│   │   └── MemoryFeed.tsx         # Infinite scroll feed
│   │
│   ├── replay/                   # Replay components
│   │   ├── ReplayCard.tsx
│   │   ├── ReplayGrid.tsx
│   │   ├── StoryPlayer.tsx        # Story view (swipeable cards)
│   │   ├── MoviePlayer.tsx        # Video player
│   │   ├── RecapPlayer.tsx        # Wrapped-style animated recap
│   │   ├── ReplayGenerator.tsx    # Generate flow
│   │   └── SceneCard.tsx          # Individual story scene
│   │
│   ├── explore/                  # Explore components
│   │   ├── SearchBar.tsx
│   │   ├── SearchResults.tsx
│   │   ├── CollectionPills.tsx
│   │   ├── CollectionDetail.tsx
│   │   ├── Timeline.tsx
│   │   ├── YearSection.tsx
│   │   ├── MonthStrip.tsx
│   │   └── InteractiveMap.tsx
│   │
│   ├── profile/                  # Profile components
│   │   ├── ProfileHeader.tsx
│   │   ├── StatsGrid.tsx
│   │   ├── StatCard.tsx
│   │   ├── AnimatedNumber.tsx     # Count-up animation
│   │   ├── PeopleList.tsx
│   │   ├── TravelMap.tsx
│   │   ├── AchievementBadge.tsx
│   │   └── AchievementGrid.tsx
│   │
│   ├── auth/                     # Auth components
│   │   ├── AuthCard.tsx
│   │   ├── SocialButton.tsx
│   │   ├── MagicLinkForm.tsx
│   │   └── GuestBanner.tsx
│   │
│   ├── onboarding/               # Onboarding components
│   │   ├── OnboardingStep.tsx
│   │   ├── StepIndicator.tsx
│   │   ├── PhotoPermission.tsx
│   │   ├── AIPreview.tsx
│   │   └── FirstMemory.tsx
│   │
│   └── shared/                   # Shared components
│       ├── AnimatedLogo.tsx
│       ├── LoadingScreen.tsx
│       ├── ErrorBoundary.tsx
│       ├── EmptyState.tsx
│       ├── PullToRefresh.tsx
│       ├── ShareSheet.tsx
│       ├── NotificationBanner.tsx
│       └── GlassCard.tsx
│
├── hooks/                        # Custom hooks
│   ├── useAuth.ts
│   ├── useMedia.ts
│   ├── useReplays.ts
│   ├── useCollections.ts
│   ├── useEvents.ts
│   ├── usePeople.ts
│   ├── useTrips.ts
│   ├── useSearch.ts
│   ├── useDailyMemory.ts
│   ├── useStats.ts
│   ├── useAchievements.ts
│   ├── useTheme.ts
│   ├── useAnimation.ts
│   ├── useDebounce.ts
│   ├── useInfiniteScroll.ts
│   ├── usePullToRefresh.ts
│   └── useReducedMotion.ts
│
├── lib/                          # Core utilities
│   ├── supabase/
│   │   ├── client.ts             # Supabase client
│   │   ├── server.ts             # Server-side client
│   │   ├── admin.ts              # Admin client (Edge Functions)
│   │   ├── storage.ts            # File upload/download
│   │   └── realtime.ts           # Realtime subscriptions
│   ├── api/                      # API layer
│   │   ├── client.ts             # Fetch wrapper (React Query)
│   │   ├── media.ts
│   │   ├── replays.ts
│   │   ├── events.ts
│   │   ├── people.ts
│   │   ├── trips.ts
│   │   ├── collections.ts
│   │   ├── search.ts
│   │   ├── stats.ts
│   │   └── user.ts
│   ├── ai/                       # AI utilities
│   │   ├── prompts.ts            # GPT/Claude prompt templates
│   │   ├── analysis.ts           # Analysis pipeline client
│   │   ├── embeddings.ts         # Embedding generation
│   │   └── story.ts              # Story generation logic
│   ├── utils/
│   │   ├── date.ts
│   │   ├── geo.ts
│   │   ├── format.ts
│   │   ├── image.ts
│   │   └── share.ts
│   └── constants.ts
│
├── styles/                       # Global styles
│   ├── globals.css
│   ├── animations.css
│   └── fonts.css
│
├── providers/                    # React providers
│   ├── AuthProvider.tsx
│   ├── ThemeProvider.tsx
│   ├── QueryProvider.tsx          # React Query
│   └── AnimationProvider.tsx      # Reduced motion context
│
└── types/                        # TypeScript types
    ├── database.ts               # Supabase generated types
    ├── media.ts
    ├── replay.ts
    ├── event.ts
    ├── person.ts
    ├── trip.ts
    ├── collection.ts
    ├── analytics.ts
    └── api.ts
```

### 12.2 Key Component Specifications

#### MemoryCard.tsx
```
Props:
  media: MediaObject
  variant: 'hero' | 'grid' | 'list' | 'story'
  aspectRatio: 'square' | '4:3' | '16:9' | 'original'
  onTap: () => void
  showOverlay: boolean
  overlayContent: 'none' | 'date' | 'caption' | 'full'

States:
  - Loading (skeleton)
  - Loaded (with blur placeholder)
  - Error (broken image fallback)
  - Selected (highlighted border)

Animations:
  - Entrance: scale 0.95→1, opacity 0→1
  - Hover: subtle lift + shadow intensify
  - Tap: scale 0.97
  - Shared element: layoutId for expand/collapse
```

#### StoryPlayer.tsx
```
Props:
  scenes: Scene[]
  autoPlay: boolean
  onComplete: () => void
  onShare: () => void

UX:
  - Full-screen, dark background
  - Swipe left/right for next/prev scene
  - Tap left/right edges: navigate
  - Tap center: pause/play
  - Swipe down: dismiss with parallax
  - Progress bar at top (segmented per scene)
  - Narration text overlay on each photo
  - Background music (fades between scenes)

Animations:
  - Scene transition: horizontal slide with crossfade
  - Text: fade in with 200ms delay after photo
  - Progress bars: animated width during scene duration
  - Dismiss: follow finger, scale down, fade
```

#### InteractiveMap.tsx
```
Props:
  clusters: Cluster[]
  trips: Trip[]
  onClusterTap: (cluster) => void
  yearRange: [number, number]

UX:
  - Full-screen map (MapLibre GL JS or Mapbox)
  - Custom styled tiles (dark, minimal)
  - Photo clusters as heatdots
  - Tap cluster → expand to photos
  - Trip routes as curved, glowing lines
  - Pinch, zoom, pan
  - Year slider at bottom
  - "Random Memory" floating button

Animations:
  - Cluster dots: pulse animation
  - Photo popup: spring expand from dot position
  - Trip routes: draw animation (path drawing)
  - Year change: fade transition
```

#### RecapPlayer.tsx (Spotify Wrapped-style)
```
Props:
  data: YearlyRecapData
  onComplete: () => void

Structure:
  1. Title card: "2024 in Review" (large text, slow zoom bg)
  2. Stats card: "X photos taken" (count-up)
  3. Top location card (map + name)
  4. Most photographed person (face + name)
  5. Fun fact card (animated reveal)
  6. Mood card (emotion graph)
  7. Travel card (distance, countries)
  8. Final card: "Here's to 2025" (CTA to share)

Animations:
  - Each card: full-screen, 3-5s auto-advance
  - Transitions: cinematic crossfade or slide
  - Numbers: count-up with spring
  - Photos: slow zoom (Ken Burns effect)
  - Background: subtle gradient animation
  - Music: synchronized to card rhythm
```

---

## 13. Performance & Privacy

### 13.1 Performance Targets

| Metric | Target | Measurement |
|--------|--------|-------------|
| Initial Load (cold) | < 2s | First Contentful Paint |
| Time to Interactive | < 3s | Lighthouse |
| App Shell Load | < 500ms | Cache-first SW |
| Image Grid Scroll | 60fps | Chrome DevTools |
| Story Transition | < 100ms | frame budget |
| Search Results | < 500ms | API response |
| AI Analysis (100 photos) | < 5min | Queue time |
| Movie Generation (1min) | < 120s | Render time |
| Map Interaction | 60fps | frame budget |
| Replay Load | < 1s | Time to first scene |

### 13.2 Optimization Strategies

**Image Pipeline:**
- Upload: compress to WebP (quality 80) on device before upload
- Thumbnails: 3 sizes (400px preview, 1080px display, 2048px full)
- CDN: Cloudflare Images for transformation, caching, optimization
- Loading: blur placeholder (10px base64), progressive loading
- Preloading: next/script for critical images, IntersectionObserver for in-viewport
- Responsive: `srcSet` with 3 breakpoints

**Data Layer:**
- React Query: aggressive caching (stale time: 5min for lists, 30min for stats)
- Supabase Realtime: only for live updates (processing status, new memories)
- Offline: Service Worker caches last session's home screen, search results
- Pagination: cursor-based for infinite scroll, offset-based for filtered views
- Deduplication: batch API calls within 100ms window

**Rendering:**
- Virtual scrolling for large photo grids (react-virtualized or custom)
- Component memoization: React.memo for cards, useMemo for expensive computations
- Tailwind purge: tree-shake unused classes
- Dynamic imports: heavy components (map, video player) loaded on demand
- Server Components: static content rendered on server, client islands for interactivity

### 13.3 Privacy Architecture

**Core Principle: Your memories, your data, your rules.**

**Data Classification:**
```
Public: Shared memories (user explicitly shares)
Private: Everything else
Processing: On-device + encrypted cloud
```

**Data Storage:**
- All media encrypted at rest (Supabase Storage encryption)
- Face embeddings: stored encrypted, never shared
- Location data: aggregated for statistics, never shared
- AI analysis results: stored per-user, isolated by RLS

**User Controls:**
- Full data export (ZIP with all photos + metadata + analysis)
- Full data deletion (cascade deletes all rows + storage files)
- Processing toggle (pause all AI analysis)
- Face recognition toggle (disable face clustering)
- Location toggle (disable geo-analysis)
- Screenshots exclusion (auto-hide from memories)

**Compliance:**
- GDPR compliant (right to access, right to deletion, data portability)
- CCPA compliant (opt-out of data sale — we don't sell data)
- SOC 2 Type II (target for premium launch)
- Children's privacy: no accounts for under 13, no targeted ads ever

**Security:**
- Row Level Security (RLS) on all tables
- Signed URLs for media access (expiring)
- Rate limiting on all endpoints
- CORS restricted to app domain
- CSP headers set
- Audit logging for sensitive operations

### 13.4 Accessibility

- WCAG 2.1 AA target (AAA where feasible)
- All images have AI-generated alt text
- Keyboard navigation for all interactive elements
- Focus indicators (custom, but visible)
- Screen reader support (ARIA labels, roles, live regions)
- Reduced motion mode (prefers-reduced-motion)
- High contrast mode
- Touch targets minimum 44x44pt
- Dynamic type support (scales with system font size)
- VoiceOver / TalkBack testing

---

## 14. Business Model

### 14.1 Pricing Tiers

| Feature | Free | Premium ($4.99/mo or $49.99/yr) |
|---------|------|----------------------------------|
| Photos | 5,000 | Unlimited |
| AI Analysis | Basic (scene, objects) | Full (faces, emotions, relationships) |
| Stories | 5/month | Unlimited |
| Movies | 2/month | Unlimited |
| Yearly Recap | Yes | Yes + Cinematic Edition |
| AI Narrations | Text only | Voiceover (ElevenLabs) |
| Export Quality | 720p | 4K |
| Watermark | Yes | Removable |
| Face Recognition | No | Yes |
| Collections | 10 | Unlimited |
| Map | Basic | Full with trips |
| Statistics | Basic | Advanced |
| Support | Email | Priority |
| Family Sharing | No | Up to 5 members |

### 14.2 Monetization Strategy

1. **Free Tier:** Generous but limited — shows enough value to convert
2. **Premium:** The core business — priced as an impulse purchase ($4.99/mo)
3. **Annual:** 2 months free incentive ($49.99/yr)
4. **Lifetime:** $149.99 (limited time, early adopters)
5. **Family:** $7.99/mo for up to 5 members (future)

### 14.3 Growth Loops

1. **Share → Signup Loop:** Shared stories show "Made with Life Replay" → recipient clicks → sees preview → signs up
2. **Daily Memory → Engagement Loop:** Push notification → user opens app → sees memory → explores more → generates story
3. **Yearly Recap → Virality Loop:** Wrapped-style recap → user shares to social → viral growth
4. **Referral Loop:** "Share a memory and both get 1 month free"

### 14.4 Revenue Projections (Year 1)

| Month | Free Users | Premium Users | Revenue |
|-------|-----------|---------------|---------|
| 1 | 10,000 | 500 | $2,500 |
| 3 | 50,000 | 3,000 | $15,000 |
| 6 | 200,000 | 15,000 | $75,000 |
| 12 | 1,000,000 | 80,000 | $400,000 |

### 14.5 Cost Structure

| Item | Cost/user/month |
|------|----------------|
| Storage (unlimited) | $0.15 |
| AI Vision API | $0.01 per 100 images |
| Embedding generation | $0.0001 per image |
| Movie rendering | $0.05 per movie |
| CDN + Bandwidth | $0.02 |
| **Total per active user** | ~$0.20-$0.50 |
| **Premium revenue** | $4.99 |
| **Gross margin** | ~90% |

---

## 15. Milestones

### Milestone 1: Foundation (Week 1-2)
**Goal: Auth + basic photo import + timeline viewer**

- [ ] Project scaffolding (Next.js 15, TypeScript, Tailwind, Framer Motion)
- [ ] Supabase project setup (DB, auth, storage, RLS)
- [ ] Design system implementation (tokens, globals, theme)
- [ ] Authentication (OAuth + magic link + guest)
- [ ] Photo import from device (PWA / native bridge)
- [ ] Supabase Storage upload with progress
- [ ] Basic timeline view (chronological grid)
- [ ] MemoryCard component (grid variant)
- [ ] Tab bar + navigation shell
- [ ] Loading states, skeletons

**Deliverable:** User can sign up, import photos, and see them in a timeline.

### Milestone 2: AI Analysis Pipeline (Week 3-4)
**Goal: Backend processes photos, extracts meaning**

- [ ] Supabase Edge Function for vision analysis (GPT-4o)
- [ ] Metadata extraction pipeline (EXIF, dates, locations)
- [ ] Scene detection (sunset, food, portrait, etc.)
- [ ] Object detection
- [ ] Aesthetic scoring
- [ ] Embedding generation + pgvector storage
- [ ] Semantic search (natural language)
- [ ] Face detection + embedding pipeline
- [ ] Face clustering (DBSCAN)
- [ ] People table population
- [ ] Reverse geocoding (location → city/country)
- [ ] Event detection (temporal clustering)
- [ ] Trip detection (geo + temporal clustering)
- [ ] Processing queue and progress tracking
- [ ] Rate limiting for free tier

**Deliverable:** New photos are automatically analyzed. Users can search "beach sunsets 2023" and get results.

### Milestone 3: Home & Daily Memory (Week 5)
**Goal: The daily emotional experience**

- [ ] Today's Memory hero component
- [ ] "This Day" stack (1, 2, 3+ years ago)
- [ ] Daily memory selection algorithm
- [ ] Memory feed (infinite scroll)
- [ ] Pull-to-refresh mechanism
- [ ] Activity feed (new analyses, memories)
- [ ] Push notifications for daily memory
- [ ] Notification preferences
- [ ] Morning/afternoon/evening greeting variants
- [ ] Double-tap to like
- [ ] Empty state for new users

**Deliverable:** User opens app and sees a meaningful memory every day.

### Milestone 4: Explore & Search (Week 6)
**Goal: Full discovery experience**

- [ ] Natural language search bar
- [ ] Semantic search API integration
- [ ] Search results grid
- [ ] Voice search (Web Speech API)
- [ ] AI Collection pills (horizontal scroll)
- [ ] Collection detail pages
- [ ] Interactive map (MapLibre GL JS)
- [ ] Map photo clusters
- [ ] Trip route overlays
- [ ] Timeline view (year/month hierarchy)
- [ ] Year sections with horizontal month strips
- [ ] Date filters
- [ ] Search suggestions
- [ ] Recent searches

**Deliverable:** User can explore their entire library through search, map, and timeline.

### Milestone 5: Stories & Replays (Week 7-8)
**Goal: The magical output — AI-generated content**

- [ ] AI Story generation engine (GPT-4o prompt pipeline)
- [ ] Story scene selection algorithm (best photos + narration)
- [ ] StoryPlayer component (swipeable scenes)
- [ ] Story music selection (AI mood-matching)
- [ ] Movie generation pipeline (FFmpeg on server)
- [ ] MoviePlayer component
- [ ] Monthly recap generation
- [ ] Yearly recap generation
- [ ] RecapPlayer (Wrapped-style)
- [ ] Replay grid (main Replay tab)
- [ ] Replay generation flow (select type, customize)
- [ ] Share integration (native share sheet)
- [ ] Progress indicators for generation

**Deliverable:** User can generate and watch beautiful AI stories and movies from their photos.

### Milestone 6: Profile & Statistics (Week 9)
**Goal: Life quantification**

- [ ] Profile header
- [ ] Stats grid (bento layout)
- [ ] AnimatedNumber component (count-up)
- [ ] People list with face thumbnails
- [ ] Person detail page (all photos + relationship timeline)
- [ ] Travel analysis map + stats
- [ ] Achievement system
- [ ] Achievement badges (rare/epic/legendary)
- [ ] Achievement unlock flow (celebration animation)
- [ ] Life statistics API
- [ ] Yearly statistics
- [ ] Friend frequency timeline

**Deliverable:** User can see a beautiful dashboard of their life statistics and achievements.

### Milestone 7: Social & Sharing (Week 10)
**Goal: Viral growth engine**

- [ ] Share sheet (native OS share)
- [ ] Shared memory page (public, read-only)
- [ ] "Made with Life Replay" watermark (toggleable)
- [ ] Social media card generation (OG image)
- [ ] Deep linking (share URL opens app)
- [ ] Referral system (share link with referral code)
- [ ] Import from Google Photos (OAuth)
- [ ] Import from iCloud
- [ ] Export all data (ZIP download)
- [ ] Collaborative collections (future)

**Deliverable:** User can share memories to social media, driving organic growth.

### Milestone 8: Premium & Monetization (Week 11)
**Goal: Revenue generation**

- [ ] Stripe / App Store / Play Store billing integration
- [ ] Subscription tier enforcement
- [ ] Premium features gating
- [ ] Upgrade prompts (smart placement, not spammy)
- [ ] Paywall screen (beautiful, not desperate)
- [ ] Free tier limits enforcement
- [ ] Subscription management page
- [ ] Restore purchases
- [ ] Family sharing setup
- [ ] Analytics event tracking

**Deliverable:** Revenue flowing. Premium features locked behind subscription.

### Milestone 9: Polish & Performance (Week 12)
**Goal: Production-ready quality**

- [ ] Performance optimization (Lighthouse score > 90)
- [ ] Image pipeline optimization (CDN, caching, responsive)
- [ ] Bundle size optimization (code splitting, tree shaking)
- [ ] Offline support (Service Worker)
- [ ] Error boundary implementation
- [ ] Edge case handling throughout
- [ ] Accessibility audit (WCAG AA)
- [ ] Dark mode refinement
- [ ] Motion refinement (reduce unused animations)
- [ ] Loading states for all async operations
- [ ] Empty states for all screens
- [ ] Error states for all API calls
- [ ] Retry logic for failed operations
- [ ] Analytics events (privacy-preserving)
- [ ] Crash reporting (Sentry)

**Deliverable:** Production-ready app with excellent performance and reliability.

### Milestone 10: Launch (Week 13-14)
**Goal: Public launch**

- [ ] Vercel deployment with CI/CD
- [ ] Staging environment
- [ ] Monitoring (health checks, alerts)
- [ ] Support system (Intercom / Crisp)
- [ ] FAQ / help center
- [ ] Privacy policy + terms of service
- [ ] App Store submission (PWA + wrappers)
- [ ] Beta testing (TestFlight / internal)
- [ ] Marketing page
- [ ] Press kit
- [ ] Launch on Product Hunt, Hacker News

**Deliverable:** Live product with real users.

---

## 16. Appendix

### 16.1 Technology Decisions & Rationale

| Decision | Choice | Why |
|----------|--------|-----|
| Framework | Next.js 15 | SSR/SSG, App Router, RSC, server actions |
| Styling | TailwindCSS v4 | Utility-first, fast iteration, themable |
| Animation | Framer Motion (motion/react) | Declarative, layout animations, spring physics |
| State | React Query + Zustand | Server state (RQ) vs client state (Zustand) |
| Backend | Supabase | Auth, DB, Storage, Realtime, Edge Functions, one platform |
| Database | PostgreSQL + pgvector | Relational + vector search, no separate DB needed |
| AI Vision | GPT-4o | Best multimodal understanding for scene/emotion/facial |
| Embeddings | text-embedding-3-large | 1536d, best quality for semantic search |
| Voice | ElevenLabs | Most natural AI voiceovers for stories |
| Video | FFmpeg + cloud rendering | Reliable, scalable, format-flexible |
| Map | MapLibre GL JS | Open source, no API key required, customizable |
| Search | pgvector + PostgreSQL FTS | Combined semantic + full-text, no extra infra |
| CDN | Cloudflare Images | Image optimization, caching, transformation |
| Deployment | Vercel | Native Next.js support, edge functions, analytics |

### 16.2 Third-Party Services

| Service | Purpose | Cost |
|---------|---------|------|
| Supabase | Backend (DB, Auth, Storage, Functions) | $25/mo (Pro) |
| OpenAI | Vision analysis, story generation | Pay per use |
| ElevenLabs | AI voiceover (premium) | Pay per use |
| Cloudflare | CDN, image optimization | $20/mo |
| MapLibre GL JS | Maps | Free (open source) |
| Sentry | Error tracking | Free tier |
| Vercel | Hosting | $20/mo (Pro) |
| Stripe | Billing | 2.9% + $0.30 per transaction |

### 16.3 Naming Conventions

| Entity | Convention | Example |
|--------|-----------|---------|
| Components | PascalCase | `MemoryCard`, `StoryPlayer` |
| Hooks | camelCase, prefixed `use` | `useMedia`, `useSearch` |
| Functions | camelCase | `fetchMemories`, `generateStory` |
| API routes | kebab-case | `/api/media/upload` |
| DB tables | snake_case | `user_profiles`, `media_analysis` |
| DB columns | snake_case | `taken_at`, `story_generated` |
| CSS classes | kebab-case (Tailwind) | `memory-card`, `story-player` |
| Types | PascalCase | `MediaObject`, `ReplayData` |
| Constants | UPPER_SNAKE_CASE | `MAX_UPLOAD_SIZE`, `FREE_TIER_LIMIT` |

### 16.4 File Naming

- Components: `ComponentName.tsx`
- Hooks: `useHookName.ts`
- Styles: `component-name.css`
- API: `resource-name.ts`
- Tests: `ComponentName.test.tsx` (co-located)

### 16.5 Git Workflow

- **Main:** Production branch. Protected. No direct pushes.
- **Staging:** Pre-production. Auto-deployed to staging.
- **Feature branches:** `feature/feature-name`
- **Bug fixes:** `fix/bug-description`
- **Commit convention:** Conventional Commits (`feat:`, `fix:`, `chore:`, `refactor:`, `perf:`)

### 16.6 Testing Strategy

| Layer | Tool | Coverage Target |
|-------|------|----------------|
| Unit tests | Vitest | 80% of utility functions |
| Component tests | React Testing Library | 70% of components |
| Integration tests | Playwright | Critical user flows |
| E2E tests | Playwright | Auth, import, generate |
| Visual regression | Chromatic | Changed components only |
| Performance | Lighthouse CI | Score > 90 |
| Accessibility | axe-core | No violations |

### 16.7 Environment Variables

```
# Supabase
NEXT_PUBLIC_SUPABASE_URL=
NEXT_PUBLIC_SUPABASE_ANON_KEY=
SUPABASE_SERVICE_ROLE_KEY=

# OpenAI
OPENAI_API_KEY=

# ElevenLabs (premium only)
ELEVENLABS_API_KEY=

# Map
NEXT_PUBLIC_MAPBOX_TOKEN=  # optional, for Mapbox basemap

# Cloudflare
CLOUDFLARE_ACCOUNT_ID=
CLOUDFLARE_API_TOKEN=

# Sentry
NEXT_PUBLIC_SENTRY_DSN=

# Vercel
VERCEL_URL=
```

### 16.8 Coding Standards

1. **No any types** — strict TypeScript everywhere
2. **No default exports** — named exports only
3. **No console.log** — use structured logging (pino for server, debug for client)
4. **No magic numbers** — all constants defined and named
5. **No inline styles** — Tailwind classes or CSS variables
6. **No unused imports** — enforced by ESLint
7. **No prop drilling beyond 3 levels** — use context or state management
8. **No files over 300 lines** — refactor into smaller modules
9. **No `useEffect` without cleanup** — always return cleanup function
10. **No hardcoded strings** — all user-facing text in constants or i18n

### 16.9 Edge Functions (Supabase)

```
supabase/functions/
├── analyze-media/         # Vision analysis for single image
├── batch-analyze/         # Batch processing for new uploads
├── detect-faces/          # Face detection + embedding
├── cluster-faces/         # DBSCAN face clustering (scheduled)
├── detect-events/         # Temporal clustering
├── detect-trips/          # Geo-temporal trip detection
├── generate-story/        # AI story generation
├── generate-movie/        # Video rendering pipeline
├── generate-monthly/      # Monthly recap generation
├── generate-yearly/       # Yearly recap generation
├── generate-embeddings/   # Embedding generation for search
├── schedule-daily/        # Daily memory selection (cron)
├── process-import/        # Cloud import (Google Photos, iCloud)
└── cleanup/               # Temp file cleanup (cron)
```

---

*End of PRD. This document is a living specification. As we build, we will refine and expand.*
