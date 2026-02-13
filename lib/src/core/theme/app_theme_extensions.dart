import 'dart:ui';

import 'package:flutter/material.dart';

import '../tokens/app_radii.dart';
import '../tokens/app_spacing.dart';

@immutable
class AppStateColors extends ThemeExtension<AppStateColors> {
  const AppStateColors({
    required this.success,
    required this.warning,
    required this.info,
  });

  final Color success;
  final Color warning;
  final Color info;

  @override
  AppStateColors copyWith({Color? success, Color? warning, Color? info}) {
    return AppStateColors(
      success: success ?? this.success,
      warning: warning ?? this.warning,
      info: info ?? this.info,
    );
  }

  @override
  AppStateColors lerp(ThemeExtension<AppStateColors>? other, double t) {
    if (other is! AppStateColors) return this;
    return AppStateColors(
      success: Color.lerp(success, other.success, t) ?? success,
      warning: Color.lerp(warning, other.warning, t) ?? warning,
      info: Color.lerp(info, other.info, t) ?? info,
    );
  }
}

@immutable
class AppDesignTokens extends ThemeExtension<AppDesignTokens> {
  const AppDesignTokens({
    required this.cardRadius,
    required this.buttonRadius,
    required this.pagePadding,
    required this.sectionGap,
  });

  final double cardRadius;
  final double buttonRadius;
  final EdgeInsets pagePadding;
  final double sectionGap;

  @override
  AppDesignTokens copyWith({
    double? cardRadius,
    double? buttonRadius,
    EdgeInsets? pagePadding,
    double? sectionGap,
  }) {
    return AppDesignTokens(
      cardRadius: cardRadius ?? this.cardRadius,
      buttonRadius: buttonRadius ?? this.buttonRadius,
      pagePadding: pagePadding ?? this.pagePadding,
      sectionGap: sectionGap ?? this.sectionGap,
    );
  }

  @override
  AppDesignTokens lerp(ThemeExtension<AppDesignTokens>? other, double t) {
    if (other is! AppDesignTokens) return this;
    return AppDesignTokens(
      cardRadius: lerpDouble(cardRadius, other.cardRadius, t) ?? cardRadius,
      buttonRadius:
          lerpDouble(buttonRadius, other.buttonRadius, t) ?? buttonRadius,
      pagePadding:
          EdgeInsets.lerp(pagePadding, other.pagePadding, t) ?? pagePadding,
      sectionGap: lerpDouble(sectionGap, other.sectionGap, t) ?? sectionGap,
    );
  }
}

abstract final class AppThemeExtensions {
  static const AppStateColors lightStateColors = AppStateColors(
    success: Color(0xFF027A48),
    warning: Color(0xFFB54708),
    info: Color(0xFF175CD3),
  );

  static const AppStateColors darkStateColors = AppStateColors(
    success: Color(0xFF6CE9A6),
    warning: Color(0xFFFEC84B),
    info: Color(0xFF84CAFF),
  );

  static const AppDesignTokens designTokens = AppDesignTokens(
    cardRadius: AppRadii.lg,
    buttonRadius: AppRadii.md,
    pagePadding: AppSpacing.screenPadding,
    sectionGap: AppSpacing.xl,
  );
}

extension AppThemeExtensionLookup on ThemeData {
  AppStateColors get stateColors => extension<AppStateColors>()!;
  AppDesignTokens get designTokens => extension<AppDesignTokens>()!;
}
