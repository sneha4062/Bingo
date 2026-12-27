# Security Policy

## Reporting a Vulnerability

Please **do not** open a public GitHub issue for security vulnerabilities, credential leaks, or privacy bugs.

Instead, report security issues privately using GitHub Security Advisories for this repository (once published) or contact the repository maintainer directly.

Please include:
- A clear description of the issue and affected component (`mobile`, `desktop`, `extension`, `backend`, or `website`).
- Minimal steps to reproduce.
- Potential impact (e.g., cross-user data exposure, token leak, privilege escalation).

## Security Commitments

- Passwords are hashed with **Argon2id**.
- Session tokens use short-lived **JWT** access tokens plus revocable, SHA-256-hashed rotating refresh tokens.
- Third-party OAuth tokens (e.g., Spotify) are encrypted at rest (**Fernet**) and never exposed to client apps.
- All cloud API routes enforce strict per-user data isolation (`user_id` scoping).
- Users can export or permanently delete their account and associated data.
- Local loopback bridges (Chrome extension ↔ Windows desktop app) bind strictly to `127.0.0.1` and require a per-install pairing token.
