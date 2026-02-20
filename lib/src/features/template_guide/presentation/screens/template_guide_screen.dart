import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../../../../core/tokens/app_spacing.dart';

class TemplateGuideScreen extends StatelessWidget {
  const TemplateGuideScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;
    return Scaffold(
      appBar: AppBar(title: const Text('Template Guide')),
      body: ListView(
        padding: const EdgeInsets.all(AppSpacing.lg),
        children: [
          Text('How to add a new feature', style: textTheme.headlineSmall),
          const SizedBox(height: AppSpacing.md),
          Text(
            '1) Create folders under features/<feature_name>\n'
            '2) Add domain contract + entities\n'
            '3) Implement data repository\n'
            '4) Add a small controller in presentation\n'
            '5) Add route in AppRouter',
            style: textTheme.bodyLarge,
          ),
          const SizedBox(height: AppSpacing.xl),
          FilledButton.icon(
            onPressed: () => context.go('/'),
            icon: const Icon(Icons.arrow_back),
            label: const Text('Back to demo'),
          ),
        ],
      ),
    );
  }
}
