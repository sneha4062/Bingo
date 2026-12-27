# BINGO Mobile (Android Only)

Flutter + Kotlin application targeting **Android** exclusively (no `ios/` target).

- **Phase 2:** Responsive dark-mode UI consuming `packages/bingo_core`.
- **Phase 3:** Kotlin `UsageStatsManager.queryEvents()` session tracking + local SQLite (`drift`).
- **Phase 6:** Opt-in `AccessibilityService` for Reels, Shorts, and Spotlight detection with confidence levels.

When Flutter SDK is installed, initialize platform files here with:
```powershell
flutter create --platforms=android --org com.bingoapp --project-name bingo_mobile apps/mobile
```
