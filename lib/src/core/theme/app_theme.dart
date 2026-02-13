import 'package:flutter/material.dart';

import 'app_color_schemes.dart';
import 'app_component_themes.dart';
import 'app_theme_extensions.dart';
import 'app_typography.dart';

abstract final class AppTheme {
  static ThemeData light() {
    final colors = AppColorSchemes.light();
    return _buildTheme(
      colorScheme: colors,
      stateColors: AppThemeExtensions.lightStateColors,
    );
  }

  static ThemeData dark() {
    final colors = AppColorSchemes.dark();
    return _buildTheme(
      colorScheme: colors,
      stateColors: AppThemeExtensions.darkStateColors,
    );
  }

  static ThemeData _buildTheme({
    required ColorScheme colorScheme,
    required AppStateColors stateColors,
  }) {
    return ThemeData(
      useMaterial3: true,
      colorScheme: colorScheme,
      scaffoldBackgroundColor: colorScheme.surface,
      textTheme: AppTypography.textTheme(colorScheme),
      appBarTheme: AppComponentThemes.appBarTheme(colorScheme),
      cardTheme: AppComponentThemes.cardTheme(colorScheme),
      elevatedButtonTheme: AppComponentThemes.elevatedButtonTheme(colorScheme),
      filledButtonTheme: AppComponentThemes.filledButtonTheme(colorScheme),
      outlinedButtonTheme: AppComponentThemes.outlinedButtonTheme(colorScheme),
      inputDecorationTheme: AppComponentThemes.inputTheme(colorScheme),
      extensions: <ThemeExtension<dynamic>>[
        stateColors,
        AppThemeExtensions.designTokens,
      ],
    );
  }
}
