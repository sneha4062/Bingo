# BINGO API Documentation (Planned Contract — v1)

> **Status:** Design contract finalized in Phase 1. Endpoints will be implemented in **Phase 5** (Spotify) and **Phase 7** (Auth, Sync, Analytics, Goals, Export). FastAPI will serve live interactive OpenAPI docs at `/docs` and `/redoc`.

**Base Path:** `/api/v1`
**Auth:** `Authorization: Bearer <access_jwt>` (all endpoints except `/auth/register`, `/auth/login`, `/auth/refresh`, `/auth/forgot-password`, `/auth/reset-password`, and `/health`).

## Endpoints Overview

### Health
| Method | Path | Purpose |
|---|---|---|
| `GET` | `/health` | Service + DB readiness probe |

### Authentication
| Method | Path | Purpose |
|---|---|---|
| `POST` | `/auth/register` | Create private user account |
| `POST` | `/auth/login` | Authenticate & return JWT + rotating refresh token |
| `POST` | `/auth/refresh` | Rotate refresh token & issue new access JWT |
| `POST` | `/auth/logout` | Revoke current device refresh token |
| `POST` | `/auth/forgot-password` | Send one-time password reset token (rate-limited) |
| `POST` | `/auth/reset-password` | Verify token, update password, revoke all sessions |

### Devices
| Method | Path | Purpose |
|---|---|---|
| `GET` | `/devices` | List user's linked Android/Windows devices |
| `POST` | `/devices` | Register a new device |
| `DELETE` | `/devices/{device_id}` | Unlink device & revoke its refresh tokens |

### Offline-First Sync
| Method | Path | Purpose |
|---|---|---|
| `POST` | `/sync/push` | Batch upload pending sessions/events (idempotent by UUID) |
| `GET` | `/sync/pull` | Incremental pull (`?since=<iso>&exclude_device=<uuid>`) |

### Activity & Analytics
| Method | Path | Purpose |
|---|---|---|
| `GET` | `/analytics/overview` | Dashboard totals (`?range=today|yesterday|7d|30d|custom&from=&to=&device_id=`) |
| `GET` | `/analytics/platforms` | Per-platform usage + content counts + confidence labels |
| `GET` | `/analytics/trends` | Daily/weekly/monthly chart series |
| `GET` | `/analytics/music` | Listening events, unique tracks, top artists, estimated duration |

### Spotify Integration
| Method | Path | Purpose |
|---|---|---|
| `GET` | `/integrations/spotify/connect` | Generate PKCE authorization URL & state |
| `GET` | `/integrations/spotify/callback` | Exchange code, encrypt tokens at rest |
| `POST` | `/integrations/spotify/sync` | Fetch `/recently-played` & `/currently-playing` |
| `DELETE` | `/integrations/spotify` | Disconnect integration & wipe stored tokens |

### Goals, Settings & Privacy
| Method | Path | Purpose |
|---|---|---|
| `GET / POST / PATCH / DELETE` | `/goals` | Manage daily screen, social, app, and Reels/Shorts goals |
| `GET / PATCH` | `/settings` | Update timezone, idle threshold, website allow-list, sync toggles |
| `GET` | `/account/export` | Download all user data as JSON (portability) |
| `DELETE` | `/account` | Permanently delete user account & cascade all records |

## Error Format

```json
{
  "error": {
    "code": "RATE_LIMITED",
    "message": "Too many requests. Please try again later.",
    "details": {}
  }
}
```
