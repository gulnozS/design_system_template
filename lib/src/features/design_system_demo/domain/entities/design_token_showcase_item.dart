import 'package:flutter/material.dart';

/// Domain entity used by presentation to render token previews.
@immutable
class DesignTokenShowcaseItem {
  const DesignTokenShowcaseItem({required this.name, required this.value});

  final String name;
  final String value;
}
