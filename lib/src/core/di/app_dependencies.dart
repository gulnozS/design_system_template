import '../../features/design_system_demo/data/repositories/design_token_repository_impl.dart';
import '../../features/design_system_demo/domain/repositories/design_token_repository.dart';
import '../../features/design_system_demo/presentation/controllers/design_system_demo_controller.dart';
import '../theme/theme_mode_controller.dart';

/// Central manual DI container.
///
/// Keep this intentionally simple: explicit dependencies and no magic.
class AppDependencies {
  AppDependencies();

  final ThemeModeController themeModeController = ThemeModeController();
  final DesignTokenRepository designTokenRepository =
      const DesignTokenRepositoryImpl();
  late final DesignSystemDemoController designSystemDemoController =
      DesignSystemDemoController(designTokenRepository: designTokenRepository);

  void dispose() {
    themeModeController.dispose();
    designSystemDemoController.dispose();
  }
}
