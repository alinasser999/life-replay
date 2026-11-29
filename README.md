# Life Replay

Life Replay is an AI memory platform that turns a phone's photo library into a searchable, living autobiography. This repository contains the Flutter client and the Supabase schema behind it.

> **Status:** Build phases 0 to 4 are complete: authentication, onboarding, the app shell, the on-device AI pipeline and memory detail. Notifications, people and travel, stories and replays, search, sharing and monetization are planned. See [MILESTONES.md](MILESTONES.md).

## Features

- **Sign-in** with Apple, Google or as a guest, backed by Supabase Auth (`lib/services/auth_service.dart`).
- **Five-step onboarding**: welcome, photo permission, AI preview, notifications and first memory.
- **Four-tab app shell**: Home, Explore, Replay and Profile.
- **Photo import** from device albums (`photo_manager`). Originals are uploaded to Supabase Storage and a `media` record is created for each one.
- **On-device analysis** after each import, using ML Kit face detection and image labeling. The analysis also reads EXIF, GPS and capture time, classifies the scene into one of 15 types, extracts a colour palette, maps an emotion to the scene and writes a metadata-driven caption.
- **Similar memories** found through tag overlap in PostgreSQL (`supabase/migrations/00002_similar_memories.sql`).
- **Memory detail** with favourites, a hero transition and a similar-memories row.
- **Localization and theming**: `lib/l10n` for strings and a light and dark theme provider.

## Planned

The following are described in `PRD.md` and `ARCHITECTURE.md` but are not implemented in this repository: GPT-4o scene analysis and embeddings, ElevenLabs voiceovers, FFmpeg video rendering of memory "movies", nightly face clustering and trip detection, and daily memory selection. The repository has no Edge Functions yet.

## Tech Stack

- **Flutter** with **Dart** (SDK `^3.12.2`), state management through `provider`
- **Supabase**: Postgres with the `pgvector` extension, Auth, Storage and Row Level Security
- **Google ML Kit** (`google_mlkit_face_detection`, `google_mlkit_image_labeling`) for on-device analysis
- `photo_manager`, `image_picker`, `cached_network_image`, `google_fonts`, `shared_preferences`

## Project Structure

```
lib/
├── main.dart          # app entry point
├── screens/           # auth, onboarding, splash, home, explore, replay, profile, memory detail
├── services/          # Supabase, auth, media, photo import, ML Kit, analysis, onboarding state
├── providers/         # auth, memories, locale and theme state
├── models/            # Memory and related models
├── widgets/           # memory card, glass card, shimmer, route transitions, empty state
├── theme/             # app theme
└── l10n/              # localized strings
supabase/migrations/   # 00001 full schema (15 tables, RLS), 00002 similar memories,
                       # 00003 grants, 00004 storage policies
test/                  # widget test
```

## Getting Started

Requirements: Flutter (stable channel, Dart 3.12 or newer) and a Supabase project.

```bash
flutter pub get
flutter run
```

The Supabase URL and anon key are read from `--dart-define` values, with defaults in `lib/services/env_config.dart`. To use your own project:

```bash
flutter run \
  --dart-define=SUPABASE_URL=https://<your-project>.supabase.co \
  --dart-define=SUPABASE_ANON_KEY=<your-anon-key>
```

Database setup: apply the files in `supabase/migrations/` in numeric order, for example in the Supabase SQL editor or with the Supabase CLI. The migrations create the tables, the `pgvector` extension, the RLS policies and the storage policies.

Checks:

```bash
flutter analyze
flutter test
```

## Docs

- [PRD.md](PRD.md): product requirements, including the AI memory pipeline
- [ARCHITECTURE.md](ARCHITECTURE.md): target system design and data flows. It describes a larger design than the Flutter code currently implements, including the planned cloud AI services.
- [DESIGN.md](DESIGN.md): visual and interaction design
- [MILESTONES.md](MILESTONES.md): build plan and what is done
