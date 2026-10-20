import 'package:flutter/material.dart';

import 'variants/home_variant_a.dart';
import 'variants/home_variant_b.dart';
import 'variants/home_variant_c.dart';
import 'variants/home_variant_d.dart';
import 'variants/home_variant_e.dart';
import 'variants/home_variant_f.dart';
import 'variants/home_variant_g.dart';
import 'variants/home_variant_h.dart';
import 'variants/home_variant_i.dart';
import 'variants/home_variant_j.dart';

class PreviewVariant {
  const PreviewVariant({
    required this.label,
    required this.builder,
    this.theme,
  });

  final String label;
  final WidgetBuilder builder;
  final ThemeData? theme;
}

final homePreviewVariants = List<PreviewVariant>.unmodifiable([
  PreviewVariant(
    label: 'A',
    builder: (_) => const HomeVariantAScreen(),
    theme: ThemeData(
      colorScheme: ColorScheme.light(
        surface: const Color(0xFFF8F0FF),
        onSurface: const Color(0xFF5D4037),
        primary: const Color(0xFF8A65FF),
      ),
    ),
  ),
PreviewVariant(
    label: 'B',
    builder: (_) => const HomeVariantBScreen(),
    theme: ThemeData(
      colorScheme: ColorScheme.light(
        surface: Colors.white,
        onSurface: Colors.black,
        primary: const Color(0xFF4A90E2),
      ),
    ),
  ),
  PreviewVariant(
    label: 'C',
    builder: (_) => const HomeVariantCScreen(),
    theme: ThemeData(
      colorScheme: ColorScheme.light(
        surface: Colors.white,
        onSurface: Colors.black,
        primary: Color(0xFF6200EE),
      ),
    ),
  ),
  PreviewVariant(
    label: 'D',
    builder: (_) => const HomeVariantDScreen(),
    theme: ThemeData(
      colorScheme: ColorScheme.light(
        surface: Colors.white,
        onSurface: Colors.black,
        primary: Color(0xFF795548),
      ),
    ),
  ),
  PreviewVariant(
    label: 'E',
    builder: (_) => const HomeVariantEScreen(),
    theme: ThemeData(
      colorScheme: ColorScheme.light(
        surface: Colors.white,
        onSurface: Colors.black,
        primary: Color(0xFF009688),
      ),
    ),
  ),
  PreviewVariant(
    label: 'F',
    builder: (_) => const HomeVariantFScreen(),
    theme: ThemeData(
      colorScheme: ColorScheme.light(
        surface: Colors.white,
        onSurface: Colors.black,
        primary: Color(0xFF009688),
      ),
    ),
  ),
  PreviewVariant(
    label: 'G',
    builder: (_) => const HomeVariantGScreen(),
    theme: ThemeData(
      colorScheme: ColorScheme.light(
        surface: Colors.white,
        onSurface: Colors.black,
        primary: Color(0xFF7B1FA2),
      ),
    ),
  ),
  PreviewVariant(
    label: 'H',
    builder: (_) => const HomeVariantHScreen(),
    theme: ThemeData(
      colorScheme: ColorScheme.light(
        surface: Colors.white,
        onSurface: Colors.black,
        primary: Color(0xFFE91E63),
      ),
    ),
  ),
  PreviewVariant(
    label: 'I',
    builder: (_) => const HomeVariantIScreen(),
    theme: ThemeData(
      colorScheme: ColorScheme.light(
        surface: Colors.white,
        onSurface: Colors.black,
        primary: Color(0xFF009688),
      ),
    ),
  ),
  PreviewVariant(
    label: 'J',
    builder: (_) => const HomeVariantJScreen(),
    theme: ThemeData(
      colorScheme: ColorScheme.light(
        surface: Colors.white,
        onSurface: Colors.black,
        primary: Color(0xFF009688),
      ),
    ),
  ),
]);