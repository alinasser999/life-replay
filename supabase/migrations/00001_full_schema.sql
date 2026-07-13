-- ============================================================
-- Life Replay — Full Database Migration
-- ============================================================

-- Enable extensions
CREATE EXTENSION IF NOT EXISTS "pgcrypto";
CREATE EXTENSION IF NOT EXISTS "postgis";
CREATE EXTENSION IF NOT EXISTS "vector";

-- ============================================================
-- USER & AUTH
-- ============================================================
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
  analysis_status TEXT DEFAULT 'pending' CHECK (analysis_status IN ('pending', 'processing', 'completed', 'failed')),
  data_size_bytes BIGINT DEFAULT 0,
  onboarded_at TIMESTAMPTZ
);
ALTER TABLE user_profiles ENABLE ROW LEVEL SECURITY;
CREATE POLICY user_profiles_isolation ON user_profiles USING (id = auth.uid());

-- ============================================================
-- MEDIA
-- ============================================================
CREATE TABLE media (
  id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
  user_id UUID NOT NULL REFERENCES user_profiles(id) ON DELETE CASCADE,
  original_filename TEXT,
  storage_path TEXT NOT NULL,
  thumbnail_path TEXT,
  preview_path TEXT,
  media_type TEXT NOT NULL CHECK (media_type IN ('photo', 'video', 'live_photo', 'screenshot')),
  width INT,
  height INT,
  file_size BIGINT,
  duration_ms INT,
  content_type TEXT,
  created_at TIMESTAMPTZ DEFAULT NOW(),
  taken_at TIMESTAMPTZ,
  taken_at_timezone TEXT,
  latitude DECIMAL(10, 7),
  longitude DECIMAL(10, 7),
  location_name TEXT,
  city TEXT,
  country TEXT,
  timezone_location TEXT,
  orientation INT DEFAULT 1,
  md5_hash TEXT,
  perceptual_hash TEXT,
  is_favorite BOOLEAN DEFAULT FALSE,
  is_archived BOOLEAN DEFAULT FALSE,
  is_deleted BOOLEAN DEFAULT FALSE,
  deleted_at TIMESTAMPTZ,
  processing_status TEXT DEFAULT 'pending' CHECK (processing_status IN ('pending', 'processing', 'completed', 'failed')),
  processing_attempts INT DEFAULT 0,
  last_processed_at TIMESTAMPTZ
);
ALTER TABLE media ENABLE ROW LEVEL SECURITY;
CREATE POLICY media_user_isolation ON media USING (user_id = auth.uid());

CREATE INDEX idx_media_user_taken ON media(user_id, taken_at DESC);
CREATE INDEX idx_media_user_favorites ON media(user_id, is_favorite) WHERE is_favorite = TRUE;
CREATE INDEX idx_media_user_not_deleted ON media(user_id) WHERE is_deleted = FALSE;

-- ============================================================
-- MEDIA ANALYSIS
-- ============================================================
CREATE TABLE media_analysis (
  id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
  media_id UUID NOT NULL REFERENCES media(id) ON DELETE CASCADE,
  user_id UUID NOT NULL REFERENCES user_profiles(id) ON DELETE CASCADE,
  scene_type TEXT,
  scene_subtype TEXT,
  aesthetic_score REAL CHECK (aesthetic_score >= 0 AND aesthetic_score <= 1),
  quality_score REAL CHECK (quality_score >= 0 AND quality_score <= 1),
  emotion TEXT,
  weather TEXT,
  time_of_day TEXT,
  season TEXT,
  objects_detected JSONB,
  colors JSONB,
  landmark TEXT,
  is_blurry BOOLEAN DEFAULT FALSE,
  people_count INT DEFAULT 0,
  description TEXT,
  caption TEXT,
  tags TEXT[],
  embedding vector(1536),
  analyzed_at TIMESTAMPTZ DEFAULT NOW(),
  model_version TEXT
);
ALTER TABLE media_analysis ENABLE ROW LEVEL SECURITY;
CREATE POLICY media_analysis_isolation ON media_analysis USING (user_id = auth.uid());

CREATE INDEX idx_media_analysis_media ON media_analysis(media_id);
CREATE INDEX idx_media_analysis_embedding ON media_analysis USING ivfflat (embedding vector_cosine_ops) WITH (lists = 100);
CREATE INDEX idx_media_analysis_tags ON media_analysis USING gin(tags);

-- ============================================================
-- PEOPLE
-- ============================================================
CREATE TABLE people (
  id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
  user_id UUID NOT NULL REFERENCES user_profiles(id) ON DELETE CASCADE,
  name TEXT,
  name_proposed_by_ai TEXT,
  face_embedding vector(512),
  cover_photo_id UUID REFERENCES media(id),
  first_seen_at TIMESTAMPTZ,
  last_seen_at TIMESTAMPTZ,
  photo_count INT DEFAULT 0,
  is_favorite BOOLEAN DEFAULT FALSE,
  relationship TEXT,
  notes TEXT,
  created_at TIMESTAMPTZ DEFAULT NOW()
);
ALTER TABLE people ENABLE ROW LEVEL SECURITY;
CREATE POLICY people_isolation ON people USING (user_id = auth.uid());

CREATE TABLE media_people (
  id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
  media_id UUID NOT NULL REFERENCES media(id) ON DELETE CASCADE,
  person_id UUID NOT NULL REFERENCES people(id) ON DELETE CASCADE,
  user_id UUID NOT NULL REFERENCES user_profiles(id) ON DELETE CASCADE,
  face_bounding_box JSONB,
  confidence REAL,
  created_at TIMESTAMPTZ DEFAULT NOW(),
  UNIQUE(media_id, person_id)
);
ALTER TABLE media_people ENABLE ROW LEVEL SECURITY;
CREATE POLICY media_people_isolation ON media_people USING (user_id = auth.uid());

-- ============================================================
-- TRIPS
-- ============================================================
CREATE TABLE trips (
  id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
  user_id UUID NOT NULL REFERENCES user_profiles(id) ON DELETE CASCADE,
  title TEXT,
  description TEXT,
  cover_photo_id UUID REFERENCES media(id),
  start_date TIMESTAMPTZ,
  end_date TIMESTAMPTZ,
  countries TEXT[],
  cities TEXT[],
  photo_count INT DEFAULT 0,
  total_distance_km REAL,
  transportation TEXT,
  mood TEXT,
  story_generated BOOLEAN DEFAULT FALSE,
  movie_generated BOOLEAN DEFAULT FALSE,
  created_at TIMESTAMPTZ DEFAULT NOW()
);
ALTER TABLE trips ENABLE ROW LEVEL SECURITY;
CREATE POLICY trips_isolation ON trips USING (user_id = auth.uid());

-- ============================================================
-- EVENTS
-- ============================================================
CREATE TABLE events (
  id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
  user_id UUID NOT NULL REFERENCES user_profiles(id) ON DELETE CASCADE,
  title TEXT,
  event_type TEXT,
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
  importance INT CHECK (importance >= 1 AND importance <= 5),
  story_generated BOOLEAN DEFAULT FALSE,
  movie_generated BOOLEAN DEFAULT FALSE,
  created_at TIMESTAMPTZ DEFAULT NOW()
);
ALTER TABLE events ENABLE ROW LEVEL SECURITY;
CREATE POLICY events_isolation ON events USING (user_id = auth.uid());

CREATE TABLE event_media (
  event_id UUID NOT NULL REFERENCES events(id) ON DELETE CASCADE,
  media_id UUID NOT NULL REFERENCES media(id) ON DELETE CASCADE,
  user_id UUID NOT NULL REFERENCES user_profiles(id) ON DELETE CASCADE,
  is_highlight BOOLEAN DEFAULT FALSE,
  order_index INT,
  PRIMARY KEY (event_id, media_id)
);
ALTER TABLE event_media ENABLE ROW LEVEL SECURITY;
CREATE POLICY event_media_isolation ON event_media USING (user_id = auth.uid());

-- ============================================================
-- COLLECTIONS
-- ============================================================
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
ALTER TABLE collections ENABLE ROW LEVEL SECURITY;
CREATE POLICY collections_isolation ON collections USING (user_id = auth.uid());

CREATE TABLE collection_media (
  collection_id UUID NOT NULL REFERENCES collections(id) ON DELETE CASCADE,
  media_id UUID NOT NULL REFERENCES media(id) ON DELETE CASCADE,
  user_id UUID NOT NULL REFERENCES user_profiles(id) ON DELETE CASCADE,
  added_at TIMESTAMPTZ DEFAULT NOW(),
  order_index INT,
  PRIMARY KEY (collection_id, media_id)
);
ALTER TABLE collection_media ENABLE ROW LEVEL SECURITY;
CREATE POLICY collection_media_isolation ON collection_media USING (user_id = auth.uid());

-- ============================================================
-- REPLAYS
-- ============================================================
CREATE TABLE replays (
  id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
  user_id UUID NOT NULL REFERENCES user_profiles(id) ON DELETE CASCADE,
  title TEXT NOT NULL,
  replay_type TEXT NOT NULL CHECK (replay_type IN ('story', 'movie', 'monthly', 'yearly', 'life_summary', 'trip', 'person', 'custom')),
  description TEXT,
  cover_photo_id UUID REFERENCES media(id),
  storage_path TEXT,
  thumbnail_path TEXT,
  duration_ms INT,
  music_style TEXT,
  narration_enabled BOOLEAN DEFAULT FALSE,
  narration_voice TEXT,
  scenes JSONB,
  mood TEXT,
  emotion_score REAL,
  fun_facts JSONB,
  is_public BOOLEAN DEFAULT FALSE,
  share_count INT DEFAULT 0,
  view_count INT DEFAULT 0,
  is_featured BOOLEAN DEFAULT FALSE,
  generated_at TIMESTAMPTZ DEFAULT NOW(),
  story_start_date TIMESTAMPTZ,
  story_end_date TIMESTAMPTZ,
  people_included UUID[],
  locations_included TEXT[],
  created_at TIMESTAMPTZ DEFAULT NOW()
);
ALTER TABLE replays ENABLE ROW LEVEL SECURITY;
CREATE POLICY replays_isolation ON replays USING (user_id = auth.uid());

-- ============================================================
-- DAILY MEMORIES
-- ============================================================
CREATE TABLE daily_memories (
  id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
  user_id UUID NOT NULL REFERENCES user_profiles(id) ON DELETE CASCADE,
  media_id UUID REFERENCES media(id),
  event_id UUID REFERENCES events(id),
  memory_date DATE NOT NULL,
  source_year INT,
  memory_type TEXT CHECK (memory_type IN ('on_this_day', 'ai_pick', 'milestone', 'friend_anniversary')),
  is_seen BOOLEAN DEFAULT FALSE,
  is_dismissed BOOLEAN DEFAULT FALSE,
  is_saved BOOLEAN DEFAULT FALSE,
  caption TEXT,
  created_at TIMESTAMPTZ DEFAULT NOW(),
  UNIQUE(user_id, memory_date)
);
ALTER TABLE daily_memories ENABLE ROW LEVEL SECURITY;
CREATE POLICY daily_memories_isolation ON daily_memories USING (user_id = auth.uid());

-- ============================================================
-- STORAGE BUCKETS
-- ============================================================
INSERT INTO storage.buckets (id, name, public, file_size_limit, allowed_mime_types)
VALUES
  ('originals', 'originals', FALSE, 1073741824, '{image/*,video/*}'),
  ('thumbnails', 'thumbnails', TRUE, 5242880, '{image/webp}'),
  ('replays', 'replays', FALSE, 536870912, '{video/mp4}');

-- ============================================================
-- AUTO-CREATE PROFILE ON SIGNUP
-- ============================================================
CREATE OR REPLACE FUNCTION handle_new_user()
RETURNS TRIGGER
LANGUAGE plpgsql
SECURITY DEFINER SET search_path = public
AS $$
BEGIN
  INSERT INTO user_profiles (id, display_name, avatar_url)
  VALUES (
    NEW.id,
    COALESCE(NEW.raw_user_meta_data->>'full_name', NEW.email),
    NEW.raw_user_meta_data->>'avatar_url'
  );
  RETURN NEW;
END;
$$;

CREATE OR REPLACE TRIGGER on_auth_user_created
  AFTER INSERT ON auth.users
  FOR EACH ROW EXECUTE FUNCTION handle_new_user();
