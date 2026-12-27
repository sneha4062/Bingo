# BINGO

**Your Digital Life. Measured.**

![Status](https://img.shields.io/badge/status-Phase%201%20Architecture-8B5CF6)
![Platforms](https://img.shields.io/badge/platforms-Android%20%7C%20Windows-22D3EE)
![License](https://img.shields.io/badge/license-MIT-green)

BINGO is an open-source, privacy-first **Digital Consumption and Screen Activity Tracking** application for **Android** and **Windows** — built to help users understand exactly where their digital time goes.

> **Current status:** Phase 1 (Project Architecture & Design System). No production app builds, screenshots, or live deployment URLs exist yet. Every feature below lists its current phase honestly.

---

## Problem Statement

Built-in screen-time tools show raw app totals, rarely break down *short-form content* (Reels, Shorts, Spotlight), don't combine phone + laptop + browser + music activity into one private dashboard, and often trap data inside a single device. BINGO brings these signals together using **offline-first storage**, **honest confidence labels**, and **strict user privacy**.

## Planned Features & Status

| Area | Details | Target Phase |
|---|---|---|
| **Architecture & Design System** | Monorepo layout, dark-mode tokens (`#0B0B0F`, `#8B5CF6`, `#22D3EE`, Inter), docs | Phase 1 (In Progress) |
| **Android & Windows UI** | Responsive dark-mode dashboard, platform cards, date filters, analytics charts | Phase 2 |
| **Android App Usage** | Real session tracking via `UsageStatsManager.queryEvents()` | Phase 3 |
| **Windows App & Website Tracking** | Win32 foreground/idle/lock monitor + Manifest V3 Chrome/Edge extension | Phase 4 |
| **Spotify Integration** | Official Web API (OAuth 2.0 PKCE), recently/currently playing, music analytics | Phase 5 |
| **Short-Form Content Detection** | Opt-in Android `AccessibilityService` for Reels/Shorts/Spotlight with confidence levels | Phase 6 |
| **Backend & Cloud Sync** | FastAPI + PostgreSQL + Alembic, multi-user auth, multi-device idempotent sync | Phase 7 |
| **Analytics & Wellness** | Daily/weekly/monthly reports, Consumption Score, custom goals & reminders | Phase 8 |
| **Testing & Security Audit** | Automated test suites, cross-user isolation tests, privacy review | Phase 9 |
| **Deployment & Releases** | Live backend, public website, signed Android APK & Windows installer | Phase 10 |

## Supported Platforms

- **Android** (mobile app via Flutter + Kotlin)
- **Windows** (desktop app via Flutter + Win32 C++, plus Chromium MV3 extension)
- *iOS, macOS, and Linux are intentionally not supported.*

## Technology Stack

| Component | Technology |
|---|---|
| Mobile & Desktop UI | Flutter + Dart (shared `packages/bingo_core`) |
| Android Native | Kotlin (`UsageStatsManager`, opt-in `AccessibilityService`) |
| Windows Native | Win32 C++ (`SetWinEventHook`, `GetLastInputInfo`, system tray) |
| Browser Integration | Chrome Extension (Manifest V3 — Chrome & Edge) |
| Backend API | Python 3.14 + FastAPI + SQLAlchemy 2.0 (async) + Alembic |
| Databases | SQLite (`drift`, offline-first local) + PostgreSQL (cloud) |
| Music Integration | Spotify Web API (OAuth 2.0 + PKCE) |
| Public Website | Modern responsive static site (Phase 10) |

## Repository Structure

```text
Bingo/
├── .github/workflows/    # CI/CD workflows (added in later phases)
├── packages/bingo_core/  # Shared Dart design system, models, DB & sync engine
├── apps/mobile/          # Flutter Android app (no ios/)
├── apps/desktop/         # Flutter Windows app (no macos/linux/ios/)
├── extensions/chrome/    # Manifest V3 browser extension
├── backend/              # FastAPI backend + Alembic migrations + tests
├── website/              # Public website
├── docs/                 # Architecture, database, API, privacy, security, limitations
├── screenshots/          # Added only once real UI is captured
├── .env.example
├── CONTRIBUTING.md
├── LICENSE
└── SECURITY.md
```

## Documentation

- [Architecture](docs/ARCHITECTURE.md)
- [Database Design](docs/DATABASE.md)
- [API Documentation](docs/API_DOCUMENTATION.md)
- [Privacy Principles](docs/PRIVACY.md)
- [Security Architecture](docs/SECURITY.md)
- [Known Limitations](docs/LIMITATIONS.md)
- [Development Roadmap](docs/ROADMAP.md)
- [Deployment Plan](docs/DEPLOYMENT.md)

## Setup Instructions

Setup commands for each component will be verified and expanded as each phase is implemented:

- **Android / Flutter** — requires Flutter SDK, Android Studio / Android SDK, and JDK 17 (`JAVA_HOME`).
- **Windows / Flutter** — requires Flutter SDK and Visual Studio 2022 with the *Desktop development with C++* workload.
- **Backend** — Python 3.14+ virtual environment inside `backend/.venv` and PostgreSQL (Phase 7).
- **Chrome Extension** — load unpacked from `extensions/chrome/` in Chrome or Edge developer mode (Phase 4).

## Privacy & Known Limitations

BINGO **never** collects private messages, passwords, unrelated browsing history, or screenshots. Detection confidence is explicitly reported as `confirmed`, `estimated`, or `unavailable`. See [docs/PRIVACY.md](docs/PRIVACY.md) and [docs/LIMITATIONS.md](docs/LIMITATIONS.md) for important platform caveats (including Android 13–16 Restricted Settings and Spotify's 2026 Personal Tier 5-user limit).

## Contributing & License

Contributions are welcome — see [CONTRIBUTING.md](CONTRIBUTING.md). Licensed under the [MIT License](LICENSE).
