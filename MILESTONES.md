# Life Replay — Flutter Build Plan

## Phase 0: Foundation ✅
- [x] Flutter project scaffold (Android + iOS + web)
- [x] Warm nostalgic theme (`#FDF1E8` cream, `#E8655A` coral, `#E8A84C` gold)
- [x] Supabase project connected (zbqjovbnzymwlogxbquh)
- [x] Database migrations applied (15 tables, RLS, storage buckets)
- [x] All screen routing (splash → auth → onboarding → home)
- [x] All widgets built (glass card, memory card, shimmer, empty state, press feedback, route transitions)

## Phase 1: Auth & Onboarding ✅
- [x] Splash screen with animated logo
- [x] Auth screen (Apple, Google, Guest) with error/loading states
- [x] 5-step onboarding (welcome, photos, AI preview, notifications, first memory)
- [x] Onboarding state persistence via SharedPreferences
- [x] AuthProvider with real-time state listener

## Phase 2: Core App Shell ✅
- [x] 4-tab layout (Home, Explore, Replay, Profile) with PageView
- [x] Bottom nav with animated active state
- [x] Double-tap scroll-to-top awareness
- [x] Home screen with FAB, shimmer loaders, error banner, daily memory
- [x] Explore screen with search bar, filter pills, people strip, recent grid
- [x] Replay screen with hero replay, grid, pull-to-refresh
- [x] Profile screen with header, stats, people section, settings with sign-out

## Phase 3: AI Pipeline (Zero-Cost, On-Device) ✅
- [x] ML Kit face detection (on-device, free)
- [x] ML Kit image labeling (scene/object detection, on-device, free)
- [x] Metadata analysis service (EXIF, dimensions, GPS, time, season)
- [x] Scene classification (15 types via multi-signal detection)
- [x] Color palette extraction
- [x] Emotion mapping per scene
- [x] Contextual caption generation (non-random, metadata-driven)
- [x] Automatic analysis after every photo import
- [x] Similar memories via PostgreSQL tag overlap (cosine similarity)

## Phase 4: Memory Detail & Viewing ✅
- [x] Memory detail screen with hero transition
- [x] Image, date, location, tags display
- [x] Favorite button with toast feedback
- [x] Similar memories row (real data from DB)
- [x] Shimmer loading during fetch
- [x] Deep navigation (similar → detail → similar)

## Phase 5: Polish & Hardening ⬜
- [ ] `flutter pub get` + build test on machine with internet
- [ ] End-to-end auth test (Apple/Google OAuth, anonymous)
- [ ] Photo import test on real iOS/Android device
- [ ] ML Kit analysis verification on real photos
- [ ] Error handling audit (network, auth, storage failures)
- [ ] Empty states audit (all screens verified)
- [ ] Loading states audit (all async operations)
- [ ] Responsive layout check (small phones, tablets)
- [ ] Platform configs (iOS Info.plist, Android manifest permissions)
- [ ] Memory detail: pinch-to-zoom, swipe dismiss

## Phase 6: Notifications ⬜
- [ ] Local push notifications for daily memories
- [ ] Notification permission handling
- [ ] Notification tap → deep link to memory
- [ ] Scheduled daily notification at configurable time
- [ ] Notification settings in Profile

## Phase 7: People & Travel ⬜
- [ ] People detail page (photo strip, relationship timeline)
- [ ] Person renaming
- [ ] Merge duplicate people
- [ ] Trip timeline view
- [ ] Travel stats (total distance, countries, longest trip)
- [ ] Mini travel map

## Phase 8: Stories & Replays ⬜
- [ ] Story generation algorithm (best-of-event photo selection)
- [ ] Story player (full-screen, swipe navigation, progress bars)
- [ ] Monthly recap generation
- [ ] Yearly recap generation
- [ ] Replay grid with filter pills
- [ ] Replay generation flow (type, photos, title)

## Phase 9: Search & Discovery ⬜
- [ ] Full-text search with highlighted results
- [ ] Search suggestions
- [ ] Recent searches
- [ ] Auto-generated collections (trips, people, pets, food)
- [ ] Collection detail pages
- [ ] Timeline zoom (year → month → day)

## Phase 10: Sharing & Export ⬜
- [ ] Native share sheet integration
- [ ] Share as image (with branded watermark)
- [ ] Deep linking (shared URL → app)
- [ ] Full data export (ZIP with metadata)
- [ ] Single memory export (original quality)

## Phase 11: Premium & Monetization ⬜
- [ ] Subscription tiers (free vs premium)
- [ ] In-app purchase setup (App Store + Play Store)
- [ ] Premium feature gating
- [ ] Upgrade prompts (contextual)
- [ ] Paywall screen

## Phase 12: Social ⬜
- [ ] Friend connections
- [ ] Collaborative collections
- [ ] Mutual memories
- [ ] Group stories

## Build Priority
```
Now:       Phase 5 (test on real device + fix issues)
Next:      Phase 6 (notifications) + Phase 7 (people/travel)
Week 3-4:  Phase 8 (stories/replays) + Phase 9 (search)
Week 5-6:  Phase 10 (sharing) + Phase 11 (premium)
Future:    Phase 12 (social) + platform expansion
```
