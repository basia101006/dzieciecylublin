import 'package:flutter/material.dart';

import 'variants/home_variant_a.dart';

class HomePreviewShell extends StatelessWidget {
  const HomePreviewShell({super.key});

  @override
  Widget build(BuildContext context) {
    return const Scaffold(body: SafeArea(child: HomeVariantAScreen()));
  }
}