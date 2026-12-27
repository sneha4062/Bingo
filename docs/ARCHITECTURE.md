# BINGO Architecture

## Overview

BINGO is an **offline-first, cross-platform Digital Consumption and Screen Activity Tracker** targeting **Android** and **Windows** only.

Every platform client collects activity locally into SQLite (`drift`), works completely offline, and optionally synchronizes delta updates to a multi-user **FastAPI + PostgreSQL** backend so one user can view unified stats across their phone and laptop.

## Component Map

```mermaid
flowchart TB
    subgraph Android["apps/mobile (Flutter + Kotlin)"]
        AUI["Dashboard UI"]
        AUS["UsageStatsManager Collector"]
        AAC["Opt-in AccessibilityService"]
        ADB[("Local SQLite (Drift)")]
        AUI --> ADB
        AUS --> ADB
        AAC --> ADB
    end

    subgraph Windows["apps/desktop (Flutter + Win32 C++)"]
        WUI["Dashboard UI"]
        WMON["Win32 Foreground & Idle Monitor"]
        WBR["Authenticated Loopback Bridge"]
        WDB[("Local SQLite (Drift)")]
        WUI --> WDB
        WMON --> WDB
        WBR --> WDB
    end

    subgraph Browser["extensions/chrome (Manifest V3)"]
        EXT["Active Tab & URL Pattern Tracker"]
    end

    subgraph Core["packages/bingo_core (Shared Dart)"]
        DS["Design System + Tokens"]
        MOD["Models + Confidence Enum"]
        SYNC["Idempotent Sync Engine"]
    end

    subgraph Cloud["backend/ (Python + FastAPI)"]
        API["REST API (/api/v1)"]
        SPT["Spotify OAuth + Encrypted Vault"]
        PG[("PostgreSQL + Alembic")]
        API --> PG
        SPT --> PG
    end

    EXT -->|"127.0.0.1 + pairing token"| WBR
    ADB <-->|"HTTPS JSON (JWT)"| API
    WDB <-->|"HTTPS JSON (JWT)"| API
    SPT <-->|"OAuth 2.0 PKCE"| Spotify["Spotify Web API"]
    Android --- Core
    Windows --- Core
```

## Key Architectural Decisions

### 1. Shared Core Package (`packages/bingo_core`)
Theme tokens, typography, `DetectionConfidence`, DTOs, Drift table definitions, Digital Consumption Score formulas, and sync logic live in `packages/bingo_core/` so Android and Windows behave identically without duplicated code. `design-tokens.json` mirrors these values for the Chrome extension and public website.

### 2. Platform-Native Collection
- **Android (`apps/mobile/android`):**
  - App usage via `UsageStatsManager.queryEvents()` (pairs `ACTIVITY_RESUMED` / `ACTIVITY_PAUSED` to reconstruct real sessions).
  - Short-form consumption via opt-in `AccessibilityService` restricted to explicit target package names (`com.instagram.android`, `com.google.android.youtube`, `com.snapchat.android`, `com.facebook.katana`). Never reads messages or unrelated apps.
- **Windows (`apps/desktop/windows`):**
  - Active app tracking via event-driven Win32 `SetWinEventHook(EVENT_SYSTEM_FOREGROUND)` + `QueryFullProcessImageNameW()`.
  - Idle tracking via `GetLastInputInfo()` and session lock/unlock events via `WTSRegisterSessionNotification`.
  - Runs as a lightweight system-tray app with optional launch-on-startup (`HKCU\...\Run`).
- **Chrome/Edge Extension (`extensions/chrome`):**
  - Manifest V3 extension restricted to user-enabled domains.
  - Tracks only when the browser window is focused, the tab is active & visible (`document.visibilityState === 'visible'`), and the user is not idle.
  - Distinguishes YouTube Shorts (`/shorts/<videoId>`) from regular videos (`/watch`).

### 3. Local-to-Desktop Bridge (Chrome Extension → Windows App)
- **MVP (Phase 4):** Local loopback HTTP listener bound strictly to `127.0.0.1`, requiring a random per-install pairing token + `Origin` header validation. Events buffer in `chrome.storage.local` if BINGO Desktop is closed.
- **Hardening option:** Migrate to **Chrome Native Messaging** (no listening socket, OS-verified host manifest).

### 4. Offline-First Sync Protocol
- Every client record gets a **client-generated UUID** and `sync_status = 'pending'`.
- **Push:** `POST /api/v1/sync/push` sends chunks (up to 200 records). PostgreSQL uses `INSERT ... ON CONFLICT (id) DO NOTHING` (or `updated_at` LWW for mutable rows like `usage_goals` / `user_settings`).
- **Pull:** `GET /api/v1/sync/pull?since=<iso_timestamp>&exclude_device=<uuid>` fetches deltas written by the user's other devices.
- **Spotify dedupe:** `music_listening_events.id` is derived deterministically from `(user_id, track_external_id, played_at)` so repeated polls of `/recently-played` never double-count.

### 5. Spotify Integration Strategy
Because Spotify's 2026 **Personal Tier** requires **Spotify Premium** for the developer account and limits each Client ID to **5 authorized users**:
- Standard flow: server-side OAuth 2.0 **PKCE** + encrypted token vault (`Fernet`) on FastAPI.
- Practical sharing fallback (documented in Phase 5/6): optional local media-session playback detection (`NotificationListenerService` on Android, WinRT SMTC on Windows) and optional "Bring Your Own Spotify Client ID" for self-hosters.

## Confidence Model

Every tracked metric carries one of three values:
- `confirmed` — directly reported by an official OS API or exact URL rule.
- `estimated` — derived via heuristics (e.g., AccessibilityService view transitions).
- `unavailable` — not obtainable through permitted APIs on that platform/version.
