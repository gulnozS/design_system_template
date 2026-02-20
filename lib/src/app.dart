import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import 'core/di/app_dependencies.dart';
import 'core/routing/app_router.dart';
import 'core/theme/app_theme.dart';

class DesignSystemApp extends StatefulWidget {
  const DesignSystemApp({super.key});

  @override
  State<DesignSystemApp> createState() => _DesignSystemAppState();
}

class _DesignSystemAppState extends State<DesignSystemApp> {
  late final AppDependencies _dependencies = AppDependencies();
  late final GoRouter _router = AppRouter.create(_dependencies);

  @override
  void dispose() {
    _dependencies.dispose();
    _router.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return ValueListenableBuilder<ThemeMode>(
      valueListenable: _dependencies.themeModeController,
      builder: (context, themeMode, _) {
        return MaterialApp.router(
          debugShowCheckedModeBanner: false,
          title: 'Design System Template',
          themeMode: themeMode,
          theme: AppTheme.light(),
          darkTheme: AppTheme.dark(),
          routerConfig: _router,
        );
      },
    );
  }
}
