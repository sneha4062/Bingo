# BINGO Deployment Plan

> **Note:** Nothing is deployed yet. URLs will be added here only after live verification in **Phase 10**.

## Target Production Stack

| Component | Recommended Host | Config Notes |
|---|---|---|
| **PostgreSQL DB** | Neon or Supabase (free tier) | SSL required (`?sslmode=require`), run `alembic upgrade head` on deploy |
| **FastAPI Backend** | Render, Railway, or Fly.io | HTTPS enforced, all secrets via env vars (`.env.example`) |
| **Public Website** | Cloudflare Pages or Vercel | Static build consuming `design-tokens.json`, zero backend secrets |
| **Android APK** | GitHub Releases | Signed using local release keystore (never committed) |
| **Windows Installer** | GitHub Releases | Built via Flutter Windows release + Inno Setup (`.exe`) |
| **Chrome Extension** | GitHub Releases (`.zip`) + optional Chrome Web Store | Unpacked install guide included |

## Pre-Launch Verification Checklist (Phase 10)
- [ ] Backend `/api/v1/health` returns `200 OK` over HTTPS
- [ ] OpenAPI `/docs` loads cleanly
- [ ] Alembic migrations applied cleanly on production Postgres
- [ ] Cross-user isolation & auth tests pass against staging
- [ ] Website live and all download links resolve to verified GitHub Release assets
- [ ] Fresh Android APK install tested on a physical phone
- [ ] Fresh Windows installer tested on a clean Windows environment
