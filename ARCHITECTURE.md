# Life Replay — Architecture

## System Overview

```
┌─────────────────────────────────────────────────────────────────────┐
│                        CLIENT (Next.js 15)                          │
│                                                                     │
│  ┌──────────┐  ┌──────────┐  ┌──────────┐  ┌──────────────────┐   │
│  │ Home Tab  │  │ Explore  │  │ Replay   │  │ Profile /        │   │
│  │           │  │ Tab      │  │ Tab      │  │ Settings         │   │
│  └────┬─────┘  └────┬─────┘  └────┬─────┘  └───────┬──────────┘   │
│       │              │              │                │              │
│       └──────────────┴──────────────┴────────────────┘              │
│                              │                                      │
│                    ┌─────────▼──────────┐                           │
│                    │   React Query      │                           │
│                    │  (Server State)    │                           │
│                    └─────────┬──────────┘                           │
│                              │                                      │
│                    ┌─────────▼──────────┐                           │
│                    │   Zustand          │                           │
│                    │  (Client State)    │                           │
│                    └─────────┬──────────┘                           │
│                              │                                      │
└──────────────────────────────┼──────────────────────────────────────┘
                               │ HTTPS / WebSocket
                               │
┌──────────────────────────────┼──────────────────────────────────────┐
│                    SU案BASE (Backend)                                │
│                              │                                      │
│  ┌────────────┐  ┌──────────▼──────────┐  ┌───────────────────┐   │
│  │ PostgreSQL │  │   Supabase Auth     │  │    Storage        │   │
│  │ + pgvector │  │  (OAuth + JWT)      │  │ (Media + Assets)  │   │
│  └──────┬─────┘  └────────────────────┘  └─────────┬─────────┘   │
│         │                                           │              │
│         └──────────────┬────────────────────────────┘              │
│                        │                                           │
│              ┌─────────▼──────────┐                                │
│              │  Edge Functions    │                                │
│              │  (Deno/TypeScript) │                                │
│              └─────────┬──────────┘                                │
│                        │                                           │
└────────────────────────┼───────────────────────────────────────────┘
                         │
              ┌──────────▼──────────┐
              │   External AI       │
              │                     │
              │  ┌───────────────┐  │
              │  │   OpenAI      │  │
              │  │  GPT-4o       │  │
              │  │  Embeddings   │  │
              │  └───────────────┘  │
              │  ┌───────────────┐  │
              │  │  ElevenLabs   │  │
              │  │  Voiceovers   │  │
              │  └───────────────┘  │
              │  ┌───────────────┐  │
              │  │  FFmpeg       │  │
              │  │  Video Render │  │
              │  └───────────────┘  │
              └─────────────────────┘
```

## Data Flow

### Photo Upload Flow
```
1. Device selects photos
2. Client compresses to WebP (q80) on-device
3. Extracts EXIF metadata
4. Generates perceptual hash (dedup)
5. Uploads to Supabase Storage (chunked, resumable)
6. Inserts record in `media` table
7. Edge Function triggered on insert:
   a. Generates 3 thumbnail sizes (400px, 1080px, 2048px)
   b. Queues for vision analysis
   c. Returns success
8. Realtime event sent to client: `media.uploaded`
9. Client updates UI optimistically
```

### AI Analysis Flow
```
1. Queue picks up new media (batch of 50)
2. For each image:
   a. Call GPT-4o Vision API
   b. Parse response: scene, objects, emotions, quality, etc.
   c. Insert into `media_analysis` table
   d. Generate embedding via text-embedding-3-large
   e. Update `embedding` column
3. After batch: trigger face detection
   a. Extract face region
   b. Generate face embedding
   c. Store in `media_people` table
4. Nightly: face clustering (DBSCAN)
   a. Cluster all face embeddings for user
   b. Create/update `people` records
   c. Map people to photos
5. Nightly: event detection
   a. Cluster photos by time (max 8h gap)
   b. Add location context
   c. Create events
6. Nightly: trip detection
   a. Group events by location clusters
   b. Detect travel between locations
   c. Create trip records
```

### Story Generation Flow
```
1. User clicks "Generate Story" (or scheduled)
2. Client POST /api/replays/generate { type: "story", reference_id }
3. Edge Function triggered:
   a. Fetch event/trip/person data
   b. Select best photos (aesthetic score > 0.6)
   c. Call GPT-4o with scene data → structured story JSON
   d. Select music (mood-matching from library)
   e. Prepare scene cards with narration
   f. Store replay record
4. If "movie" type: queue video rendering
   a. Fetch full-resolution photos
   b. Generate video segments with Ken Burns effect
   c. Add transitions (crossfade)
   d. Overlay narration text
   e. Add music track
   f. Render via FFmpeg (1080p 30fps)
   g. Upload MP4 to storage
   h. Update replay record with video URL
5. Realtime event: `story.generated`
6. Client navigates to StoryPlayer / MoviePlayer
```

### Daily Memory Selection Flow
```
1. Cron job runs midnight (configurable timezone)
2. For each user:
   a. Fetch media from today's date (any year)
   b. Rank by: aesthetic score, people count, event importance
   c. Select best match
   d. Generate AI caption for the memory
   e. Insert into `daily_memories` table
3. Push notification prepared
4. On user open: fetch today's daily_memory
5. Display as hero on Home tab
```

## RLS Policy Design

### Media Table
```sql
-- Users can only see their own media
CREATE POLICY media_select ON media
  FOR SELECT USING (auth.uid() = user_id AND is_deleted = FALSE);

-- Users can insert their own media
CREATE POLICY media_insert ON media
  FOR INSERT WITH CHECK (auth.uid() = user_id);

-- Users can update their own media
CREATE POLICY media_update ON media
  FOR UPDATE USING (auth.uid() = user_id);
```

### Shared Memories
```sql
-- Shared memories are publicly readable (with valid token)
CREATE POLICY shared_memories_select ON shared_memories
  FOR SELECT USING (
    auth.uid() = user_id OR 
    (is_public = TRUE AND expires_at > NOW())
  );
```

## Caching Strategy

### React Query Defaults
```typescript
const queryClient = new QueryClient({
  defaultOptions: {
    queries: {
      staleTime: 5 * 60 * 1000,      // 5min (lists rarely change)
      gcTime: 30 * 60 * 1000,         // Keep in cache 30min
      retry: 2,
      refetchOnWindowFocus: false,     // No refetch on tab switch
      refetchOnReconnect: true,        // Refetch on reconnect
    },
  },
});
```

### Cache Invalidation
- On media upload: invalidate `['media']` queries
- On story generation: invalidate `['replays']`
- On face rename: invalidate `['people']`
- On profile update: invalidate `['profile']`

## Error Handling Strategy

### API Errors
```typescript
// Standard API error response
{
  error: {
    code: string,        // e.g. 'MEDIA_NOT_FOUND'
    message: string,     // User-friendly message
    details?: any        // Dev details (hidden in production)
  }
}
```

### Client Error Boundaries
- Each tab wrapped in ErrorBoundary
- Each modal wrapped separately (modal crash shouldn't crash app)
- Fallback UI: contextual retry button, not generic "Something went wrong"

### Retry Logic
- Network errors: auto-retry 3x with exponential backoff (1s, 2s, 4s)
- Upload failures: resume from last chunk
- AI analysis failures: re-queue with max 3 attempts
- All retries have max cap to prevent infinite loops

## Security Checklist

- [x] All API routes behind Supabase RLS
- [x] JWT authentication on all requests
- [x] Storage signed URLs with expiration (1h default)
- [x] CORS restricted to production domain
- [x] CSP headers set (script-src, img-src, connect-src)
- [x] Rate limiting on auth endpoints (5/min)
- [x] File upload validation (type, size, malware scan)
- [x] SQL injection protection (parameterized queries)
- [x] No secrets in client-side code
- [x] Audit logging for sensitive operations
- [x] GDPR data export/deletion endpoints
- [x] HTTPS enforced everywhere
- [x] XSS protection (React default + Content-Security-Policy)
- [x] CSRF protection (SameSite cookies, CSRF tokens)
