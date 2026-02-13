import 'package:flutter/material.dart';

import 'core/theme/app_theme.dart';
import 'core/theme/theme_mode_controller.dart';
import 'features/design_system_demo/presentation/screens/design_system_demo_screen.dart';

class DesignSystemApp extends StatefulWidget {
  const DesignSystemApp({super.key});

  @override
  State<DesignSystemApp> createState() => _DesignSystemAppState();
}

class _DesignSystemAppState extends State<DesignSystemApp> {
  final ThemeModeController _themeModeController = ThemeModeController();

  @override
  void dispose() {
    _themeModeController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return ValueListenableBuilder<ThemeMode>(
      valueListenable: _themeModeController,
      builder: (context, themeMode, _) {
        return MaterialApp(
          debugShowCheckedModeBanner: false,
          title: 'Design System Template',
          themeMode: themeMode,
          theme: AppTheme.light(),
          darkTheme: AppTheme.dark(),
          home: DesignSystemDemoScreen(
            themeModeController: _themeModeController,
          ),
        );
      },
    );
  }
}
