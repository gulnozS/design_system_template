import '../../domain/entities/design_token_showcase_item.dart';
import '../../domain/repositories/design_token_repository.dart';

/// Basic in-memory token source.
///
/// Replace with remote/local config in large apps if design tokens are managed
/// outside the app.
class DesignTokenRepositoryImpl implements DesignTokenRepository {
  const DesignTokenRepositoryImpl();

  @override
  List<DesignTokenShowcaseItem> spacingItems() {
    return const [
      DesignTokenShowcaseItem(name: 'xxs', value: 2),
      DesignTokenShowcaseItem(name: 'xs', value: 4),
      DesignTokenShowcaseItem(name: 'sm', value: 8),
      DesignTokenShowcaseItem(name: 'md', value: 12),
      DesignTokenShowcaseItem(name: 'lg', value: 16),
      DesignTokenShowcaseItem(name: 'xl', value: 24),
      DesignTokenShowcaseItem(name: 'xxl', value: 32),
      DesignTokenShowcaseItem(name: 'xxxl', value: 48),
    ];
  }
}
