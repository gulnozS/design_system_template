# Flutter Design System Template

Production-ready Material 3 design system architecture for Flutter apps.

## Highlights

- Light + dark themes with semantic `ColorScheme`.
- Scalable typography mapped to Material 3 text roles.
- Reusable token system (spacing, sizes, radii, elevation).
- `ThemeExtension` support for custom enterprise tokens.
- Responsive layout helpers for mobile/tablet/desktop.
- Component-level theming for app-wide consistency.
- Clean architecture-inspired folder layout.

## Flutter Version

- Flutter stable `>=3.24.0`
- Dart `^3.10.8`

## Folder Structure

```text
lib/
  main.dart
  src/
    app.dart
    core/
      layout/
        breakpoints.dart
        responsive_layout.dart
      theme/
        app_color_schemes.dart
        app_component_themes.dart
        app_theme.dart
        app_theme_extensions.dart
        app_typography.dart
        theme_mode_controller.dart
      tokens/
        app_elevations.dart
        app_radii.dart
        app_sizes.dart
        app_spacing.dart
    features/
      design_system_demo/
        data/
          repositories/
            design_token_repository.dart
        domain/
          entities/
            design_token_showcase_item.dart
        presentation/
          screens/
            design_system_demo_screen.dart
          widgets/
            color_swatch_tile.dart
            showcase_section.dart
```

## Usage

1. Run `flutter pub get`.
2. Start the app with `flutter run`.
3. Open `Design System Template` screen to inspect tokens and component styles.
4. Use the palette icon in the app bar to switch `system/light/dark` modes.

## Extending The System

- Add new semantic tokens via `ThemeExtension` in
  `lib/src/core/theme/app_theme_extensions.dart`.
- Keep all component defaults in `app_component_themes.dart`.
- Add new features in `lib/src/features/<feature_name>/` with
  `presentation/domain/data` layers.
