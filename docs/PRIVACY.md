# BINGO Privacy Principles

BINGO handles sensitive behavioral metadata (which apps you use and for how long). Privacy is a core engineering requirement, not an afterthought.

## What BINGO Collects (With Explicit Consent)

- **Android app sessions:** App package name, session start/end timestamps, duration, confidence label.
- **Android short-form events (opt-in only):** Platform name (`instagram`, `youtube`, `snapchat`, `facebook`), event type (`reel`, `short`, `spotlight`), timestamp, dwell duration, non-PII dedupe hash, confidence label.
- **Windows app sessions:** Executable/display name, session start/end, idle-adjusted duration.
- **Browser website sessions (opt-in extension only):** Domain hostname and category (`shorts`, `reels`, `video`, `music`, `general`) for user-enabled websites only.
- **Spotify playback (opt-in OAuth only):** Track name, artist, album, duration, and played-at timestamp returned by Spotify's official API.

## What BINGO NEVER Collects

- Private messages, DMs, chats, emails, or SMS content.
- Passwords, OTPs, payment details, or keystrokes.
- Screenshots or screen recordings.
- Unrelated browsing history, incognito browsing, or full arbitrary URLs with query parameters.
- Contacts, location, camera, or microphone data.

## User Controls

- **Granular toggles:** Disable Accessibility tracking, website tracking, cloud sync, or Spotify anytime.
- **Offline-first mode:** Keep all activity strictly on-device by disabling cloud sync.
- **Data export:** Download your full personal dataset as JSON (`/api/v1/account/export`).
- **Account deletion:** Permanently delete your cloud account and cascade-delete all associated records (`/api/v1/account`).
- **Transparency:** Every permission prompt explains *what* is read, *why*, and *how* to revoke it.
