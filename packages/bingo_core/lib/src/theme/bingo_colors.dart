import 'package:flutter/material.dart';

/// Canonical dark-mode color palette for BINGO.
///
/// Keep in sync with `packages/bingo_core/design-tokens.json`.
abstract final class BingoColors {
  // Surfaces
  static const Color background = Color(0xFF0B0B0F);
  static const Color backgroundSecondary = Color(0xFF111118);
  static const Color card = Color(0xFF171720);
  static const Color elevated = Color(0xFF1F1F2B);
  static const Color borderSubtle = Color(0xFF262633);

  // Brand accents
  static const Color accentPrimary = Color(0xFF8B5CF6);
  static const Color accentPrimaryMuted = Color(0x298B5CF6);
  static const Color accentSecondary = Color(0xFF22D3EE);
  static const Color accentSecondaryMuted = Color(0x2422D3EE);

  // Text
  static const Color textPrimary = Color(0xFFFFFFFF);
  static const Color textSecondary = Color(0xFFA1A1AA);
  static const Color textTertiary = Color(0xFF71717A);

  // Semantic / Confidence statuses
  static const Color confirmed = Color(0xFF22C55E);
  static const Color estimated = Color(0xFFF59E0B);
  static const Color unavailable = Color(0xFF71717A);
  static const Color danger = Color(0xFFEF4444);

  // Platform identity markers (subtle chart & card indicator dots)
  static const Color instagram = Color(0xFFE1306C);
  static const Color youtube = Color(0xFFFF0033);
  static const Color snapchat = Color(0xFFFFFC00);
  static const Color facebook = Color(0xFF1877F2);
  static const Color spotify = Color(0xFF1DB954);
  static const Color vscode = Color(0xFF007ACC);
  static const Color browser = Color(0xFF22D3EE);
}
