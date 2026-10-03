import 'package:flutter/material.dart';

import 'home_variant_registry.dart';
import 'home_variant_switcher.dart';

class HomePreviewShell extends StatefulWidget {
  const HomePreviewShell({super.key});

  @override
  State<HomePreviewShell> createState() => _HomePreviewShellState();
}

class _HomePreviewShellState extends State<HomePreviewShell> {
  int _selectedVariant = 0;

  @override
  Widget build(BuildContext context) {
    final variants = homePreviewVariants;

    if (variants.isEmpty) {
      return const SizedBox.shrink();
    }

    final selectedVariant = _selectedVariant
        .clamp(0, variants.length - 1)
        .toInt();
    final currentVariant = variants[selectedVariant];

    return Column(
      children: [
        Expanded(child: _PreviewVariantView(variant: currentVariant)),
        HomeVariantSwitcher(
          labels: variants.map((variant) => variant.label).toList(),
          selectedVariant: selectedVariant,
          onVariantSelected: (variant) {
            setState(() {
              _selectedVariant = variant;
            });
          },
        ),
      ],
    );
  }
}

class _PreviewVariantView extends StatelessWidget {
  const _PreviewVariantView({required this.variant});

  final PreviewVariant variant;

  @override
  Widget build(BuildContext context) {
    final theme = variant.theme;

    if (theme == null) {
      return variant.builder(context);
    }

    return Theme(
      data: theme,
      child: Builder(builder: variant.builder),
    );
  }
}
