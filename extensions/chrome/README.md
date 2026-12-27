# BINGO Browser Extension (Manifest V3)

Optional **Chrome / Microsoft Edge** extension for active, allow-listed website tracking.

- **Phase 4:** Tracks only the focused window + active visible tab + non-idle time for user-enabled domains (YouTube, Instagram, Spotify, Snapchat, and configurable sites).
- Distinguishes YouTube Shorts (`/shorts/<id>`) from regular videos (`/watch`) without collecting unrelated browsing history.
- Sends events only to the authenticated local BINGO Desktop loopback bridge (or queues them in `chrome.storage.local` while desktop is closed).
