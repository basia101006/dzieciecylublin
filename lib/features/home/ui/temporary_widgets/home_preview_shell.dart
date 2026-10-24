import 'package:flutter/material.dart';

import '../widgets/panda_widget.dart';
import '../widgets/category_cloud.dart';
import '../widgets/sun_smiles_widget.dart';

class HomePreviewShell extends StatelessWidget {
  const HomePreviewShell({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(body: _HomeVariantAScreen());
  }
}

class _HomeVariantAScreen extends StatelessWidget {
  _HomeVariantAScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(24),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          const Text(
            'Dziecięcy Lublin',
            style: TextStyle(
              fontSize: 32,
              fontWeight: FontWeight.bold,
              color: Color(0xFF5D4037),
            ),
          ),
          const SizedBox(height: 32),
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: const [
              PandaWidget(
                color: Color(0xFF4A90E2),
                name: 'Basia',
                balloonCount: 3,
              ),
              SizedBox(width: 24),
              PandaWidget(
                color: Color(0xFFFFB6C1),
                name: 'Zosia',
                balloonCount: 2,
              ),
            ],
          ),
          const SizedBox(height: 32),
          _buildCategoryChips(context),
          const SizedBox(height: 32),
          SunSmilesWidget(onTap: null),
          const SizedBox(height: 48),
          _buildAddButton(context),
        ],
      ),
    );
  }

  Widget _buildCategoryChips(BuildContext context) {
    final List<Map<String, dynamic>> categories = [
      {'label': 'Platforma Sprzedażowa', 'color': Color(0xFF88C0D0)},
      {'label': 'Opieka zdrowotna', 'color': Color(0xFFFF8C00)},
      {'label': 'Nianie', 'color': Color(0xFF4A90E2)},
      {'label': 'Atrakcje', 'color': Color(0xFFFFB6C1)},
      {'label': 'Zajęcia dodatkowe', 'color': Color(0xFFFFB6C1)},
      {'label': 'Sklepy stacjonarne', 'color': Color(0xFF88C0D0)},
      {'label': 'Korepetycje', 'color': Color(0xFFFF8C00)},
      {'label': 'Pogaduchy', 'color': Color(0xFF4A90E2)},
      {'label': 'Wydarzenia', 'color': Color(0xFFFFB6C1)},
      {'label': 'Edukacja', 'color': Color(0xFF88C0D0)},
    ];

    return Wrap(
      spacing: 8,
      runSpacing: 8,
      alignment: WrapAlignment.center,
      children: categories.map((cat) => CategoryCloud(
        color: cat['color'] as Color,
        label: cat['label'] as String,
        onTap: () => debugPrint('Navigating to ${cat['label']}'),
      )).toList(),
    );
  }

  Widget _buildAddButton(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: const Color(0xFF5D4037),
        borderRadius: BorderRadius.circular(24),
      ),
      child: Center(
        child: Text(
          '+ Dodaj rzecz',
          style: const TextStyle(
            color: Colors.white,
            fontSize: 18,
            fontWeight: FontWeight.bold,
          ),
        ),
      ),
    );
  }
}