import 'package:flutter/material.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return const Scaffold(body: SafeArea(child: _HomePreviewShell()));
  }
}

class _HomePreviewShell extends StatelessWidget {
  const _HomePreviewShell({super.key});

  @override
  Widget build(BuildContext context) {
    return const Center(
      child: Text('Wariant A: Dwie Pandy i Chmurki Kategorii'),
    );
  }
}