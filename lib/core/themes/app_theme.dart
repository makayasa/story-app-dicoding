import 'package:flutter/material.dart';

import 'app_colors.dart';

class AppTheme {
  static ThemeData lightTheme = ThemeData(
    useMaterial3: true,
    // colorScheme: ColorScheme.fromSeed(seedColor: AppColors.cream),
    colorScheme: ColorScheme(
      brightness: .light,
      primary: AppLightColors.primary,
      onPrimary: AppLightColors.onPrimary,
      secondary: AppLightColors.secondary,
      onSecondary: AppLightColors.onSecondary,
      tertiary: AppLightColors.tertiary,
      onTertiary: AppLightColors.onTertiary,
      error: AppLightColors.error,
      onError: AppLightColors.onError,
      //
      surface: AppLightColors.surface,
      onSurface: AppLightColors.onSurface,
      onSurfaceVariant: AppLightColors.onSurfaceVar,
      surfaceDim: AppLightColors.surfaceDim,
      surfaceBright: AppLightColors.surfaceBright,
      surfaceContainer: AppLightColors.surfContainer,
      surfaceContainerLowest: AppLightColors.surfContainerLowest,
      surfaceContainerLow: AppLightColors.surfContainerLow,
      surfaceContainerHigh: AppLightColors.surfContainerHigh,
      surfaceContainerHighest: AppLightColors.surfContainerHighest,
      //
      primaryContainer: AppLightColors.primaryContainer,
      onPrimaryContainer: AppLightColors.onPrimaryContainer,
      secondaryContainer: AppLightColors.onSecondaryContainer,
      tertiaryContainer: AppLightColors.tertiaryContainer,
      onTertiaryContainer: AppLightColors.onTertiaryContainer,
      errorContainer: AppLightColors.errorContainer,
      onErrorContainer: AppLightColors.onErrorContainer,
      //
      outline: AppLightColors.outline,
      outlineVariant: AppLightColors.outlineVariant,
    ),
  );
}
