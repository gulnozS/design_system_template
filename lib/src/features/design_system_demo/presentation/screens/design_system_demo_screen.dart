import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../../../../core/layout/responsive_layout.dart';
import '../../../../core/theme/app_theme_extensions.dart';
import '../../../../core/theme/theme_mode_controller.dart';
import '../../../../core/tokens/app_elevations.dart';
import '../../../../core/tokens/app_radii.dart';
import '../../../../core/tokens/app_sizes.dart';
import '../../../../core/tokens/app_spacing.dart';
import '../controllers/design_system_demo_controller.dart';
import '../widgets/color_swatch_tile.dart';
import '../widgets/showcase_section.dart';

class DesignSystemDemoScreen extends StatelessWidget {
  const DesignSystemDemoScreen({
    required this.themeModeController,
    required this.controller,
    super.key,
  });

  final ThemeModeController themeModeController;
  final DesignSystemDemoController controller;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colors = theme.colorScheme;
    final stateColors = theme.stateColors;
    final tokens = theme.designTokens;
    final maxWidth = context.responsiveValue<double>(
      mobile: AppSizes.maxContentWidthMobile,
      tablet: AppSizes.maxContentWidthTablet,
      desktop: AppSizes.maxContentWidthDesktop,
    );

    return Scaffold(
      appBar: AppBar(
        title: const Text('Design System Template'),
        actions: [
          IconButton(
            onPressed: () => context.go('/guide'),
            icon: const Icon(Icons.school_outlined),
            tooltip: 'Template guide',
          ),
          PopupMenuButton<ThemeMode>(
            onSelected: themeModeController.setThemeMode,
            icon: const Icon(Icons.palette_outlined),
            itemBuilder: (context) => const [
              PopupMenuItem(
                value: ThemeMode.system,
                child: Text('System mode'),
              ),
              PopupMenuItem(value: ThemeMode.light, child: Text('Light mode')),
              PopupMenuItem(value: ThemeMode.dark, child: Text('Dark mode')),
            ],
          ),
        ],
      ),
      body: Center(
        child: ConstrainedBox(
          constraints: BoxConstraints(maxWidth: maxWidth),
          child: ListView(
            padding: tokens.pagePadding,
            children: [
              Text(
                'Material 3 + scalable token architecture',
                style: theme.textTheme.headlineSmall,
              ),
              const SizedBox(height: AppSpacing.sm),
              Text(
                'Core tokens, semantic colors, typography, responsive layouts, '
                'and component-level theming for enterprise apps.',
                style: theme.textTheme.bodyLarge,
              ),
              SizedBox(height: tokens.sectionGap),
              ResponsiveLayout(
                mobile: _buildSectionsGrid(context, crossAxisCount: 1),
                tablet: _buildSectionsGrid(context, crossAxisCount: 2),
                desktop: _buildSectionsGrid(context, crossAxisCount: 2),
              ),
              const SizedBox(height: AppSpacing.xl),
              ShowcaseSection(
                title: 'Semantic Colors',
                subtitle: 'ColorScheme + custom state tokens (ThemeExtension).',
                child: Wrap(
                  runSpacing: AppSpacing.md,
                  spacing: AppSpacing.xl,
                  children: [
                    ColorSwatchTile(name: 'primary', color: colors.primary),
                    ColorSwatchTile(name: 'surface', color: colors.surface),
                    ColorSwatchTile(name: 'error', color: colors.error),
                    ColorSwatchTile(
                      name: 'success',
                      color: stateColors.success,
                    ),
                    ColorSwatchTile(
                      name: 'warning',
                      color: stateColors.warning,
                    ),
                    ColorSwatchTile(name: 'info', color: stateColors.info),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildSectionsGrid(
    BuildContext context, {
    required int crossAxisCount,
  }) {
    final children = [
      _typographySection(context),
      _componentsSection(context),
      _spacingSection(context),
      _surfaceSection(context),
    ];

    if (crossAxisCount == 1) {
      return Column(
        children:
            children
                .expand(
                  (widget) => [widget, const SizedBox(height: AppSpacing.lg)],
                )
                .toList()
              ..removeLast(),
      );
    }

    return LayoutBuilder(
      builder: (context, constraints) {
        final tileWidth =
            (constraints.maxWidth - AppSpacing.lg * (crossAxisCount - 1)) /
            crossAxisCount;
        return Wrap(
          spacing: AppSpacing.lg,
          runSpacing: AppSpacing.lg,
          children: children
              .map((widget) => SizedBox(width: tileWidth, child: widget))
              .toList(),
        );
      },
    );
  }

  Widget _typographySection(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;
    return ShowcaseSection(
      title: 'Typography Scale',
      subtitle: 'Role-based text styles for consistent hierarchy.',
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text('headlineSmall', style: textTheme.headlineSmall),
          const SizedBox(height: AppSpacing.sm),
          Text('titleMedium', style: textTheme.titleMedium),
          const SizedBox(height: AppSpacing.sm),
          Text('bodyMedium', style: textTheme.bodyMedium),
          const SizedBox(height: AppSpacing.sm),
          Text('labelLarge', style: textTheme.labelLarge),
        ],
      ),
    );
  }

  Widget _componentsSection(BuildContext context) {
    return ShowcaseSection(
      title: 'Component Theming',
      subtitle: 'Shared styles for buttons, cards, and form fields.',
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const TextField(decoration: InputDecoration(labelText: 'Email')),
          const SizedBox(height: AppSpacing.md),
          Wrap(
            spacing: AppSpacing.sm,
            runSpacing: AppSpacing.sm,
            children: const [
              FilledButton(onPressed: null, child: Text('Disabled')),
              FilledButton(onPressed: _noop, child: Text('Primary')),
              OutlinedButton(onPressed: _noop, child: Text('Outlined')),
            ],
          ),
        ],
      ),
    );
  }

  Widget _spacingSection(BuildContext context) {
    return ShowcaseSection(
      title: 'Spacing + Sizing',
      subtitle: 'Backed by repository + controller for scalability.',
      child: ListenableBuilder(
        listenable: controller,
        builder: (context, _) {
          final items = controller.spacingItems;
          return Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              for (var i = 0; i < items.length; i++) ...[
                _SpacingRow(label: items[i].name, size: items[i].value),
                if (i < items.length - 1) const SizedBox(height: AppSpacing.sm),
              ],
              const SizedBox(height: AppSpacing.sm),
              const Text('buttonHeight: 44  |  inputHeight: 48  |  iconLg: 24'),
            ],
          );
        },
      ),
    );
  }

  Widget _surfaceSection(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    return ShowcaseSection(
      title: 'Radius + Elevation',
      subtitle: 'Controlled depth and shape for visual consistency.',
      child: Wrap(
        spacing: AppSpacing.lg,
        runSpacing: AppSpacing.lg,
        children: [
          _TokenSurface(
            label: 'r=${AppRadii.md}, e=${AppElevations.level1}',
            radius: AppRadii.md,
            elevation: AppElevations.level1,
            color: colorScheme.surface,
          ),
          _TokenSurface(
            label: 'r=${AppRadii.xl}, e=${AppElevations.level3}',
            radius: AppRadii.xl,
            elevation: AppElevations.level3,
            color: colorScheme.surface,
          ),
        ],
      ),
    );
  }
}

class _SpacingRow extends StatelessWidget {
  const _SpacingRow({required this.label, required this.size});

  final String label;
  final double size;

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        SizedBox(width: 80, child: Text(label)),
        Container(
          width: size * 5,
          height: 10,
          decoration: BoxDecoration(
            color: Theme.of(context).colorScheme.primary,
            borderRadius: BorderRadius.circular(4),
          ),
        ),
      ],
    );
  }
}

class _TokenSurface extends StatelessWidget {
  const _TokenSurface({
    required this.label,
    required this.radius,
    required this.elevation,
    required this.color,
  });

  final String label;
  final double radius;
  final double elevation;
  final Color color;

  @override
  Widget build(BuildContext context) {
    return Material(
      elevation: elevation,
      color: color,
      borderRadius: BorderRadius.circular(radius),
      child: Container(
        width: 160,
        padding: const EdgeInsets.all(AppSpacing.md),
        child: Text(label),
      ),
    );
  }
}

void _noop() {}
