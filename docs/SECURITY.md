# BINGO Security Architecture

## Authentication & Sessions
- **Password hashing:** Argon2id (`argon2-cffi`).
- **Access tokens:** Short-lived JWTs (15 min expiry) signed with a secret from `JWT_SECRET_KEY`.
- **Refresh tokens:** Opaque cryptographically random tokens rotated on every refresh; stored in PostgreSQL as **SHA-256 hashes** (`refresh_tokens.token_hash`), scoped per `device_id`, and revocable individually or globally on password reset.

## Data Isolation (Multi-Tenancy)
- Every authenticated backend query scopes rows strictly by `user_id == current_user.id`.
- Automated cross-user access tests (Phase 9) verify User A cannot read, modify, or delete User B's sessions, devices, goals, or exports.

## Third-Party OAuth Token Protection
- Spotify OAuth uses **Authorization Code + PKCE** flow with random CSRF `state`.
- Access and refresh tokens are encrypted at rest with **Fernet** (`TOKEN_ENCRYPTION_KEY` from environment variables).
- Spotify `CLIENT_SECRET` never ships in Android APKs, Windows executables, or the Chrome extension.

## Network & Local Bridge Security
- All cloud communication uses **HTTPS/TLS** in production.
- Strict CORS allow-list (`BINGO_ALLOWED_ORIGINS`).
- Rate limiting on auth, password-reset, and sync endpoints.
- Windows ↔ Chrome extension loopback bridge binds strictly to `127.0.0.1` and requires a random per-install pairing token + `Origin` validation.

## Secrets Management
- `.env`, keystores (`*.jks`, `*.keystore`), and `*.pem`/`*.key` files are excluded via `.gitignore`.
- Only `.env.example` (with placeholder values) is committed.
