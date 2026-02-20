import '../entities/design_token_showcase_item.dart';

/// Repository contract for design token data.
abstract interface class DesignTokenRepository {
  List<DesignTokenShowcaseItem> spacingItems();
}
