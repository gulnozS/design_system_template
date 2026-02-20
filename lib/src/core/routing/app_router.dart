import 'package:go_router/go_router.dart';

import '../../features/design_system_demo/presentation/screens/design_system_demo_screen.dart';
import '../../features/template_guide/presentation/screens/template_guide_screen.dart';
import '../di/app_dependencies.dart';

abstract final class AppRouter {
  static GoRouter create(AppDependencies dependencies) {
    return GoRouter(
      routes: [
        GoRoute(
          path: '/',
          builder: (context, state) {
            return DesignSystemDemoScreen(
              themeModeController: dependencies.themeModeController,
              controller: dependencies.designSystemDemoController,
            );
          },
        ),
        GoRoute(
          path: '/guide',
          builder: (context, state) => const TemplateGuideScreen(),
        ),
      ],
    );
  }
}
