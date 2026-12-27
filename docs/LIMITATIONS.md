# Known Technical Limitations

BINGO reports real platform constraints openly instead of fabricating metrics.

## 1. Android Short-Form Content Detection
Instagram, YouTube, Snapchat, and Facebook do **not** provide public APIs exposing Reels, Shorts, or Spotlight view counts.
- Detection relies on opt-in `AccessibilityService` view-hierarchy heuristics and dwell thresholds.
- App updates from Meta, Google, or Snap can alter view IDs/layouts and break detection until selectors are updated.
- Inline autoplay Reels in the Facebook/Instagram home feed cannot always be distinguished reliably from static posts.
- When selectors fail, BINGO reports **`unavailable`** rather than guessing.

## 2. Android Restricted Settings & Google Play Policy
- On **Android 13–16**, sideloaded APKs trigger **Restricted Settings**, blocking `AccessibilityService` until the user manually enables *App Info → ⋮ → Allow restricted settings*.
- Google Play strictly restricts `AccessibilityService` to accessibility-first apps; non-accessibility usage risks rejection. Public Android distribution therefore targets **GitHub Releases APK** with transparent setup instructions.

## 3. Android OEM Battery Optimizations
Manufacturers (Xiaomi, Oppo, Vivo, OnePlus, Samsung) aggressively kill background services. Users may need to exempt BINGO from battery optimization for continuous tracking.

## 4. Spotify Web API (2026 Tier Restrictions)
- **Personal Tier** (formerly Development Mode) requires the developer account to hold an active **Spotify Premium** subscription and caps each Client ID at **5 authorized users**.
- Public multi-user access requires Spotify **Business Tier** (KYB business verification).
- `GET /v1/me/player/recently-played` only returns the **last 50 tracks**, NOT lifetime history. BINGO builds its own history only from the moment you connect.
- Listening events (replays included) are clearly separated from unique track counts.

## 5. Browser Coverage
The Manifest V3 extension supports **Chrome, Edge, and Chromium-based browsers**. Non-Chromium browsers (e.g., Firefox) are currently tracked at the Windows application level only.

## 6. Windows Elevated Apps & Multi-Device Overlap
- Apps running as Administrator may restrict metadata reading from a non-elevated monitor process (UIPI).
- Using phone and laptop simultaneously causes raw per-device totals to exceed wall-clock time; dashboards should clearly distinguish **device totals** from **combined/deduplicated time**.
- Client clock skew is mitigated by storing both client `observed_at` and server `received_at`.
