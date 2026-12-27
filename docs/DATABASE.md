# BINGO Database Architecture

BINGO uses **two synchronized database engines**:
- **SQLite (via `drift`)** on Android and Windows for offline-first local capture and reactive UI queries.
- **PostgreSQL (via SQLAlchemy 2.0 async + Alembic)** on the cloud backend for multi-user storage, cross-device sync, and analytics.

## Entity Relationship Diagram

```mermaid
erDiagram
    users ||--o{ devices : owns
    users ||--o{ refresh_tokens : authenticates
    users ||--o{ password_reset_tokens : resets
    users ||--o{ connected_integrations : connects
    users ||--o{ usage_goals : configures
    users ||--|| user_settings : has
    users ||--o{ daily_summaries : aggregates
    users ||--o{ app_sessions : records
    users ||--o{ website_sessions : records
    users ||--o{ content_consumption_events : records
    users ||--o{ music_listening_events : records

    devices ||--o{ app_sessions : captures
    devices ||--o{ website_sessions : captures
    devices ||--o{ content_consumption_events : captures
    devices ||--o{ refresh_tokens : scoped_to

    applications ||--o{ app_sessions : tracked_in
    applications ||--o{ content_consumption_events : source_app
    applications ||--o{ usage_goals : optional_target
```

## Core Tables

### `users`
- `id` (`UUID`, PK)
- `email` (`CITEXT`, UNIQUE, NOT NULL)
- `password_hash` (`TEXT`, NOT NULL — Argon2id)
- `display_name` (`TEXT`, NOT NULL)
- `email_verified` (`BOOL`, default `false`)
- `created_at`, `updated_at`, `deleted_at` (`TIMESTAMPTZ`)

### `devices`
- `id` (`UUID`, PK)
- `user_id` (`UUID`, FK → `users.id`, ON DELETE CASCADE)
- `device_name` (`TEXT`)
- `platform` (`ENUM`: `android` | `windows`)
- `os_version`, `app_version` (`TEXT`)
- `last_sync_at`, `created_at` (`TIMESTAMPTZ`)

### `applications`
Canonical catalog of known apps mapped across platforms.
- `id` (`UUID`, PK)
- `canonical_key` (`TEXT`, UNIQUE — e.g., `instagram`, `youtube`, `spotify`, `vscode`, `chrome`)
- `display_name` (`TEXT`)
- `android_package` (`TEXT`, nullable — e.g., `com.instagram.android`)
- `windows_executable` (`TEXT`, nullable — e.g., `Code.exe`)
- `category` (`ENUM`: `social` | `video` | `music` | `productive` | `browser` | `other`)
- `is_system_default` (`BOOL`)

### `app_sessions`
- `id` (`UUID`, PK — client-generated for idempotent sync)
- `user_id` (`UUID`, FK → `users.id`, ON DELETE CASCADE)
- `device_id` (`UUID`, FK → `devices.id`, ON DELETE CASCADE)
- `application_id` (`UUID`, FK → `applications.id`)
- `started_at`, `ended_at` (`TIMESTAMPTZ`)
- `duration_seconds` (`INT`, CHECK `>= 0`)
- `is_idle_adjusted` (`BOOL`)
- `confidence` (`ENUM`: `confirmed` | `estimated` | `unavailable`)
- `received_at` (`TIMESTAMPTZ`, server clock for drift detection)
- `updated_at` (`TIMESTAMPTZ`), `is_deleted` (`BOOL`, default `false`)

### `website_sessions`
- `id` (`UUID`, PK — client-generated)
- `user_id`, `device_id` (`UUID`, FK)
- `browser_name` (`TEXT`)
- `domain` (`TEXT` — hostname only; never stores full private URLs/queries)
- `url_category` (`ENUM`: `shorts` | `reels` | `spotlight` | `video` | `music` | `general`)
- `started_at`, `ended_at` (`TIMESTAMPTZ`)
- `duration_seconds` (`INT`, CHECK `>= 0`)
- `confidence` (`ENUM`)
- `received_at`, `updated_at` (`TIMESTAMPTZ`), `is_deleted` (`BOOL`)

### `content_consumption_events`
- `id` (`UUID`, PK — client-generated)
- `user_id`, `device_id`, `application_id` (`UUID`, FK)
- `platform_source` (`ENUM`: `instagram` | `youtube` | `snapchat` | `facebook` | `web_youtube` | `web_instagram`)
- `content_type` (`ENUM`: `reel` | `short` | `spotlight` | `other`)
- `observed_at` (`TIMESTAMPTZ`)
- `dwell_seconds` (`INT`)
- `confidence` (`ENUM`)
- `content_hash` (`TEXT`, nullable — non-PII fingerprint for scroll-bounce dedupe)
- `detection_method` (`TEXT` — e.g., `accessibility_v1`, `url_pattern`)
- `received_at`, `updated_at` (`TIMESTAMPTZ`), `is_deleted` (`BOOL`)

### `music_listening_events`
- `id` (`UUID`, PK — deterministic UUIDv5/hash from `user_id + track_external_id + played_at`)
- `user_id` (`UUID`, FK → `users.id`, ON DELETE CASCADE)
- `provider` (`ENUM`: `spotify` | `local_media`)
- `track_external_id` (`TEXT`)
- `track_name`, `artist_names`, `album_name` (`TEXT`)
- `duration_ms`, `estimated_listened_ms` (`INT`)
- `played_at` (`TIMESTAMPTZ`)
- `is_unique_track_first_seen` (`BOOL`)
- `confidence` (`ENUM`)
- `updated_at` (`TIMESTAMPTZ`)

### `daily_summaries`
Pre-aggregated daily rollup per user (per device and combined where `device_id IS NULL`).
- `id` (`UUID`, PK)
- `user_id` (`UUID`, FK)
- `summary_date` (`DATE` — user local timezone)
- `device_id` (`UUID`, nullable FK)
- `total_screen_seconds`, `social_media_seconds`, `productive_seconds`, `distracting_seconds`, `music_seconds` (`INT`)
- `reels_count`, `shorts_count`, `spotlight_count`, `music_events_count` (`INT`)
- `consumption_score` (`INT`, 0–100)
- `computed_at` (`TIMESTAMPTZ`)

### `usage_goals`
- `id` (`UUID`, PK)
- `user_id` (`UUID`, FK)
- `application_id` (`UUID`, nullable FK)
- `goal_type` (`ENUM`: `daily_screen` | `social_media` | `app_limit` | `reels_limit` | `shorts_limit`)
- `target_value` (`INT` — seconds or item count)
- `notifications_enabled`, `is_active` (`BOOL`)
- `updated_at` (`TIMESTAMPTZ`)

### `connected_integrations`
- `id` (`UUID`, PK)
- `user_id` (`UUID`, FK)
- `provider` (`ENUM`: `spotify`)
- `external_user_id` (`TEXT`)
- `encrypted_access_token`, `encrypted_refresh_token` (`TEXT` — Fernet ciphertext)
- `token_expires_at` (`TIMESTAMPTZ`)
- `scopes` (`TEXT`)
- `status` (`ENUM`: `active` | `revoked` | `error`)
- `last_synced_at` (`TIMESTAMPTZ`)

### `user_settings`
- `user_id` (`UUID`, PK & FK → `users.id`)
- `timezone` (`TEXT`, default `UTC`)
- `idle_threshold_seconds` (`INT`, default `120`)
- `cloud_sync_enabled` (`BOOL`, default `true`)
- `accessibility_tracking_enabled` (`BOOL`, default `false`)
- `website_tracking_enabled` (`BOOL`, default `false`)
- `allowed_websites` (`JSONB`)
- `wellness_notifications_enabled` (`BOOL`, default `true`)
- `privacy_consent_at`, `updated_at` (`TIMESTAMPTZ`)

### Auth Support Tables
- `refresh_tokens`: `id`, `user_id`, `device_id`, `token_hash` (SHA-256 UNIQUE), `expires_at`, `revoked_at`, `created_at`
- `password_reset_tokens`: `id`, `user_id`, `token_hash` (SHA-256 UNIQUE), `expires_at`, `used_at`, `created_at`

## Key Indexes & Constraints

- `app_sessions (user_id, started_at DESC)` and `(user_id, updated_at)`
- `website_sessions (user_id, domain, started_at DESC)`
- `content_consumption_events (user_id, content_type, observed_at DESC)` and `(user_id, content_hash)`
- `music_listening_events (user_id, played_at DESC)`
- `daily_summaries` UNIQUE `(user_id, summary_date, COALESCE(device_id, '00000000-0000-0000-0000-000000000000'))`

## Local SQLite Differences

Clients store only the signed-in user's rows plus a `sync_status` column (`pending` | `synced` | `failed`) and **never** store server-only secrets (`password_hash`, `encrypted_refresh_token`, `refresh_tokens.token_hash`).
