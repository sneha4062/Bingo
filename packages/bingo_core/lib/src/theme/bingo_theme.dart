import 'package:flutter/material.dart';

import 'bingo_colors.dart';
import 'bingo_spacing.dart';
import 'bingo_typography.dart';

/// Builds the official dark-mode Material 3 theme for BINGO.
abstract final class BingoTheme {
  static ThemeData dark() {
    final colorScheme = const ColorScheme.dark(
      brightness: Brightness.dark,
      primary: BingoColors.accentPrimary,
      onPrimary: BingoColors.textPrimary,
      secondary: BingoColors.accentSecondary,
      onSecondary: BingoColors.background,
      surface: BingoColors.card,
      onSurface: BingoColors.textPrimary,
      onSurfaceVariant: BingoColors.textSecondary,
      error: BingoColors.danger,
      onError: BingoColors.textPrimary,
      outline: BingoColors.borderSubtle,
      outlineVariant: BingoColors.borderSubtle,
    );

    return ThemeData(
      useMaterial3: true,
      brightness: Brightness.dark,
      colorScheme: colorScheme,
      fontFamily: BingoTypography.fontFamily,
      scaffoldBackgroundColor: BingoColors.background,
      canvasColor: BingoColors.backgroundSecondary,
      textTheme: BingoTypography.textTheme,
      cardTheme: CardThemeData(
        color: BingoColors.card,
        elevation: 0,
        margin: EdgeInsets.zero,
        shape: RoundedRectangleBorder(
          borderRadius: BingoRadii.card,
          side: const BorderSide(color: BingoColors.borderSubtle, width: 1),
        ),
      ),
      appBarTheme: const AppBarTheme(
        backgroundColor: BingoColors.background,
        foregroundColor: BingoColors.textPrimary,
        elevation: 0,
        scrolledUnderElevation: 0,
        centerTitle: false,
      ),
      dividerTheme: const DividerThemeData(
        color: BingoColors.borderSubtle,
        thickness: 1,
        space: 1,
      ),
      chipTheme: ChipThemeData(
        backgroundColor: BingoColors.backgroundSecondary,
        selectedColor: BingoColors.accentPrimaryMuted,
        labelStyle: BingoTypography.textTheme.labelMedium,
        side: const BorderSide(color: BingoColors.borderSubtle),
        shape: RoundedRectangleBorder(borderRadius: BingoRadii.chip),
      ),
      inputDecorationTheme: InputDecorationTheme(
        filled: true,
        fillColor: BingoColors.backgroundSecondary,
        hintStyle: const TextStyle(color: BingoColors.textTertiary),
        border: OutlineInputBorder(
          borderRadius: BingoRadii.input,
          borderSide: const BorderSide(color: BingoColors.borderSubtle),
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BingoRadii.input,
          borderSide: const BorderSide(color: BingoColors.borderSubtle),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BingoRadii.input,
          borderSide: const BorderSide(color: BingoColors.accentPrimary),
        ),
      ),
      navigationBarTheme: const NavigationBarThemeData(
        backgroundColor: BingoColors.backgroundSecondary,
        indicatorColor: BingoColors.accentPrimaryMuted,
        elevation: 0,
      ),
      navigationRailTheme: const NavigationRailThemeData(
        backgroundColor: BingoColors.backgroundSecondary,
        indicatorColor: BingoColors.accentPrimaryMuted,
        elevation: 0,
      ),
      snackBarTheme: SnackBarThemeData(
        backgroundColor: BingoColors.elevated,
        contentTextStyle: BingoTypography.textTheme.bodyMedium,
        behavior: SnackBarBehavior.floating,
        shape: RoundedRectangleBorder(borderRadius: BingoRadii.input),
      ),
    );
  }
}
