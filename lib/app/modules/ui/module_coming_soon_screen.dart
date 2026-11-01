import 'package:flutter/material.dart';

import '../../../features/home/models/home_module.dart';
import '../../../features/home/ui/home_module_labels.dart';
import '../../../l10n/l10n.dart';

/// Temporary destination for paid modules that are unlocked but not built yet.
class ModuleComingSoonScreen extends StatelessWidget {
  const ModuleComingSoonScreen({super.key, required this.module});

  final HomeModule module;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final theme = Theme.of(context);

    return Scaffold(
      appBar: AppBar(title: Text(homeModuleLabel(l10n, module))),
      body: SafeArea(
        child: Center(
          child: Padding(
            padding: const EdgeInsets.all(24),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Icon(
                  homeModuleIcon(module),
                  size: 56,
                  color: theme.colorScheme.primary,
                ),
                const SizedBox(height: 16),
                Text(
                  l10n.moduleComingSoonTitle,
                  textAlign: TextAlign.center,
                  style: theme.textTheme.headlineSmall,
                ),
                const SizedBox(height: 12),
                Text(
                  l10n.moduleComingSoonBody,
                  textAlign: TextAlign.center,
                  style: theme.textTheme.bodyLarge,
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
