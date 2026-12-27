# BINGO Desktop (Windows Only)

Flutter + Win32 C++ application targeting **Windows** exclusively (no `macos/`, `linux/`, or `ios/` targets).

- **Phase 2:** Responsive dark-mode desktop dashboard consuming `packages/bingo_core`.
- **Phase 4:** Win32 `SetWinEventHook` foreground tracking, `GetLastInputInfo` idle detection, lock/sleep handling, system tray, and authenticated `127.0.0.1` loopback bridge for the Chrome/Edge extension.

When Flutter SDK and Visual Studio 2022 (Desktop development with C++) are installed, initialize platform files here with:
```powershell
flutter create --platforms=windows --org com.bingoapp --project-name bingo_desktop apps/desktop
```
