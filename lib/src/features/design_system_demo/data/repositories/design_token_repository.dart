import '../../domain/entities/design_token_showcase_item.dart';

/// Data-source seam for future remote/local token sync.
///
/// Keeping a repository contract early makes large apps easier to evolve from
/// static tokens to backend-driven design configuration.
class DesignTokenRepository {
  const DesignTokenRepository();

  List<DesignTokenShowcaseItem> spacingItems() {
    return const [
      DesignTokenShowcaseItem(name: 'xxs', value: '2'),
      DesignTokenShowcaseItem(name: 'xs', value: '4'),
      DesignTokenShowcaseItem(name: 'sm', value: '8'),
      DesignTokenShowcaseItem(name: 'md', value: '12'),
      DesignTokenShowcaseItem(name: 'lg', value: '16'),
      DesignTokenShowcaseItem(name: 'xl', value: '24'),
    ];
  }
}
