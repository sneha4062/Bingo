# Contributing to BINGO

Thank you for your interest in contributing to **BINGO**!

## Supported Platforms

BINGO officially supports **Android** and **Windows** only. Please do not submit iOS, macOS, or Linux platform scaffolding.

## Core Principles

1. **Honesty over fake metrics.** Never fabricate reel/short counts, mock analytics in production flows, or undocumented API claims. Always label detection confidence (`confirmed`, `estimated`, or `unavailable`).
2. **Privacy by default.** Never capture private messages, passwords, full unrelated browsing history, or screenshots. Collect the minimum data required.
3. **No secrets in Git.** Use `.env.example` as a template and keep real keys/keystores ignored.
4. **Test before claiming it works.** Include unit/integration tests and describe how you verified your change.

## Development Workflow

1. Fork the repository and create a feature branch from `main` (e.g., `feat/windows-idle-tracker`).
2. Keep pull requests focused on a single feature or bug fix.
3. Match existing folder structure and design tokens (`packages/bingo_core/design-tokens.json`).
4. Update relevant files in `docs/` when changing architecture, schema, or API contracts.
5. Run the relevant linters and tests for every package you touch before opening a PR.

## Reporting Bugs

Include:
- Platform & OS version (e.g., Android 14 / Windows 11 24H2)
- App / extension / backend version
- Steps to reproduce
- Expected vs. actual behavior
- Relevant sanitized logs (remove tokens, emails, and personal data)
