import 'package:flutter/material.dart';

/// Semantic color setup for light and dark Material 3 themes.
abstract final class AppColorSchemes {
  static const Color seed = Color(0xFF3B82F6);

  static ColorScheme light() {
    final base = ColorScheme.fromSeed(
      seedColor: seed,
      brightness: Brightness.light,
    );
    return base.copyWith(
      primary: const Color(0xFF175CD3),
      onPrimary: Colors.white,
      secondary: const Color(0xFF0E9384),
      tertiary: const Color(0xFF9333EA),
      error: const Color(0xFFB42318),
      surface: const Color(0xFFF8FAFC),
      onSurface: const Color(0xFF0F172A),
      surfaceContainerHighest: const Color(0xFFE2E8F0),
      outline: const Color(0xFF94A3B8),
      shadow: Colors.black.withValues(alpha: 0.12),
    );
  }

  static ColorScheme dark() {
    final base = ColorScheme.fromSeed(
      seedColor: seed,
      brightness: Brightness.dark,
    );
    return base.copyWith(
      primary: const Color(0xFF93C5FD),
      onPrimary: const Color(0xFF082F49),
      secondary: const Color(0xFF5EEAD4),
      tertiary: const Color(0xFFD8B4FE),
      error: const Color(0xFFFDA29B),
      surface: const Color(0xFF020617),
      onSurface: const Color(0xFFE2E8F0),
      surfaceContainerHighest: const Color(0xFF1E293B),
      outline: const Color(0xFF64748B),
      shadow: Colors.black.withValues(alpha: 0.4),
    );
  }
}
