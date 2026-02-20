# Flutter Design System Template

Production-ready Flutter design system starter for large apps, but intentionally
simple to follow.

## Quick Start

```bash
flutter pub get
flutter run
```

After launch:

- `/` route: design system showcase
- `/guide` route: how to add a new feature using this architecture

## What You Get

- Material 3 light/dark themes
- Semantic color system (`ColorScheme`)
- Token system (spacing, sizes, radii, elevation)
- `ThemeExtension` for custom design tokens
- Responsive helper for mobile/tablet/desktop
- Component-level theming
- Manual DI bootstrap (no magic)
- `go_router` navigation shell
- Feature-first clean architecture-inspired structure

## Architecture (Simple and Scalable)

- `core/` for app-wide primitives (theme, routing, DI, tokens, layout)
- `features/<feature>/` for vertical slices
  - `presentation/` UI + controller
  - `domain/` entities + contracts
  - `data/` implementations

This keeps senior-level scalability while staying easy to onboard.

## Folder Structure

```text
lib/
  main.dart
  src/
    app.dart
    core/
      di/
        app_dependencies.dart
      layout/
        breakpoints.dart
        responsive_layout.dart
      routing/
        app_router.dart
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
            design_token_repository_impl.dart
        domain/
          entities/
            design_token_showcase_item.dart
          repositories/
            design_token_repository.dart
        presentation/
          controllers/
            design_system_demo_controller.dart
          screens/
            design_system_demo_screen.dart
          widgets/
            color_swatch_tile.dart
            showcase_section.dart
      template_guide/
        presentation/
          screens/
            template_guide_screen.dart
```

## Where To Edit What

- Global theme setup:
  - `lib/src/core/theme/app_theme.dart`
  - `lib/src/core/theme/app_color_schemes.dart`
  - `lib/src/core/theme/app_component_themes.dart`
  - `lib/src/core/theme/app_typography.dart`
- Design tokens:
  - `lib/src/core/tokens/`
  - `lib/src/core/theme/app_theme_extensions.dart`
- Routing:
  - `lib/src/core/routing/app_router.dart`
- Dependencies (DI):
  - `lib/src/core/di/app_dependencies.dart`

## Add a New Feature (5 Steps)

1. Create:
   - `features/<feature>/domain`
   - `features/<feature>/data`
   - `features/<feature>/presentation`
2. Define repository contract in `domain/repositories`.
3. Implement contract in `data/repositories`.
4. Add a small controller in `presentation/controllers`.
5. Register screen route in `core/routing/app_router.dart`.

## Why This Template Works

- No over-engineered framework or DI package
- Clear boundaries that scale to enterprise apps
- Easy for a new teammate to read and ship in day one
