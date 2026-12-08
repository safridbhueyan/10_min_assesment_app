import 'package:flutter/material.dart';

import 'app_colors_extension.dart';
import 'app_spacing_extension.dart';

abstract final class AppTheme {
  static ThemeData get light =>
      _build(Brightness.light, AppColorsExtension.light);

  static ThemeData get dark => _build(Brightness.dark, AppColorsExtension.dark);

  static ThemeData _build(Brightness brightness, AppColorsExtension colors) {
    final spacing = AppSpacingExtension.standard;
    final colorScheme = ColorScheme(
      brightness: brightness,
      primary: colors.primary,
      onPrimary: Colors.white,
      secondary: colors.primarySoft,
      onSecondary: colors.ink,
      error: colors.danger,
      onError: Colors.white,
      surface: colors.surface,
      onSurface: colors.ink,
    );

    return ThemeData(
      useMaterial3: true,
      brightness: brightness,
      colorScheme: colorScheme,
      scaffoldBackgroundColor: colors.background,
      appBarTheme: AppBarTheme(
        backgroundColor: colors.background,
        foregroundColor: colors.ink,
        elevation: 0,
        scrolledUnderElevation: 0,
        centerTitle: false,
        titleTextStyle: TextStyle(
          color: colors.ink,
          fontSize: 22,
          fontWeight: FontWeight.w700,
          letterSpacing: -0.3,
        ),
      ),
      textTheme: TextTheme(
        titleLarge: TextStyle(
          color: colors.ink,
          fontSize: 20,
          fontWeight: FontWeight.w700,
          letterSpacing: -0.2,
        ),
        titleMedium: TextStyle(
          color: colors.ink,
          fontSize: 16,
          fontWeight: FontWeight.w600,
          height: 1.3,
        ),
        bodyMedium: TextStyle(color: colors.ink, fontSize: 14, height: 1.45),
        bodySmall: TextStyle(
          color: colors.inkMuted,
          fontSize: 13,
          height: 1.35,
        ),
        labelLarge: TextStyle(
          color: colors.primary,
          fontSize: 14,
          fontWeight: FontWeight.w600,
        ),
        labelMedium: TextStyle(
          color: colors.ink,
          fontSize: 13,
          fontWeight: FontWeight.w600,
        ),
      ),
      filledButtonTheme: FilledButtonThemeData(
        style: FilledButton.styleFrom(
          backgroundColor: colors.primary,
          foregroundColor: Colors.white,
          padding: EdgeInsets.symmetric(
            horizontal: spacing.xl,
            vertical: spacing.md,
          ),
          shape: const StadiumBorder(),
          textStyle: const TextStyle(fontSize: 14, fontWeight: FontWeight.w600),
        ),
      ),
      snackBarTheme: SnackBarThemeData(
        backgroundColor: colors.snackbarBg,
        contentTextStyle: TextStyle(
          color: colors.snackbarFg,
          fontSize: 14,
          fontWeight: FontWeight.w500,
        ),
        actionTextColor: colors.snackbarAction,
        behavior: SnackBarBehavior.floating,
        elevation: 6,
        insetPadding: EdgeInsets.symmetric(
          horizontal: spacing.lg,
          vertical: spacing.md,
        ),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(spacing.md + 2),
        ),
      ),
      dividerTheme: DividerThemeData(
        color: colors.borderRead,
        thickness: 1,
        space: 1,
      ),
      extensions: [colors, spacing],
    );
  }
}

extension AppThemeContextX on BuildContext {
  AppColorsExtension get appColors =>
      Theme.of(this).extension<AppColorsExtension>() ??
      AppColorsExtension.light;

  AppSpacingExtension get appSpacing =>
      Theme.of(this).extension<AppSpacingExtension>() ??
      AppSpacingExtension.standard;
}
