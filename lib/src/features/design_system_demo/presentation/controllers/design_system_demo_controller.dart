import 'package:flutter/foundation.dart';

import '../../domain/entities/design_token_showcase_item.dart';
import '../../domain/repositories/design_token_repository.dart';

/// Lightweight presentation controller.
///
/// This gives a clear pattern for scaling features while staying simple.
class DesignSystemDemoController extends ChangeNotifier {
  DesignSystemDemoController({
    required DesignTokenRepository designTokenRepository,
  }) : _designTokenRepository = designTokenRepository {
    load();
  }

  final DesignTokenRepository _designTokenRepository;

  List<DesignTokenShowcaseItem> spacingItems = const [];

  void load() {
    spacingItems = _designTokenRepository.spacingItems();
    notifyListeners();
  }
}
