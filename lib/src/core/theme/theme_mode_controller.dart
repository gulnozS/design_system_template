import 'package:flutter/material.dart';

/// Central app theme-mode state.
///
/// Kept as a tiny controller so large apps can swap this for a persisted
/// implementation (shared prefs, remote profile, etc.) without touching UI.
class ThemeModeController extends ValueNotifier<ThemeMode> {
  ThemeModeController() : super(ThemeMode.system);

  void setThemeMode(ThemeMode mode) {
    value = mode;
  }

  void cycleThemeMode() {
    value = switch (value) {
      ThemeMode.system => ThemeMode.light,
      ThemeMode.light => ThemeMode.dark,
      ThemeMode.dark => ThemeMode.system,
    };
  }
}
