import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

ThemeData homeVariantATheme() {
  const seedColor = Color(0xFFFF6B35);
  const brightness = Brightness.light;

  final colorScheme = ColorScheme.fromSeed(
    seedColor: seedColor,
    brightness: brightness,
  ).copyWith(
    primary: seedColor,
    primaryContainer: const Color(0xFFFFF0EB),
    onPrimary: Colors.white,
    secondary: const Color(0xFFFFA8D5BA),
    secondaryContainer: const Color(0xFFE8F5EE),
    surface: Colors.white,
    surfaceVariant: const Color(0xFFF5F5F5),
    surfaceContainerHighest: const Color(0xFFF5F5F5),
    onSurface: const Color(0xFF1A1A1A),
    onSurfaceVariant: const Color(0xFF666666),
    outline: const Color(0xFFE0E0E0),
    shadow: const Color(0x1A000000),
  );

  final textTheme = TextTheme(
    displayLarge: GoogleFonts.plusJakartaSans(
      fontSize: 32,
      fontWeight: FontWeight.w800,
      height: 1.2,
      color: colorScheme.onSurface,
    ),
    headlineMedium: GoogleFonts.plusJakartaSans(
      fontSize: 24,
      fontWeight: FontWeight.w700,
      height: 1.3,
      color: colorScheme.onSurface,
    ),
    titleLarge: GoogleFonts.inter(
      fontSize: 18,
      fontWeight: FontWeight.w600,
      height: 1.3,
      color: colorScheme.onSurface,
    ),
    bodyMedium: GoogleFonts.inter(
      fontSize: 14,
      fontWeight: FontWeight.w400,
      height: 1.4,
      color: colorScheme.onSurface,
    ),
    bodySmall: GoogleFonts.inter(
      fontSize: 12,
      fontWeight: FontWeight.w400,
      height: 1.4,
      color: colorScheme.onSurfaceVariant,
    ),
    labelLarge: GoogleFonts.inter(
      fontSize: 12,
      fontWeight: FontWeight.w600,
      height: 1.3,
      color: colorScheme.onSurface,
    ),
  );

  return ThemeData(
    useMaterial3: true,
    colorScheme: colorScheme,
    textTheme: textTheme,
    scaffoldBackgroundColor: Colors.transparent,
    cardTheme: CardThemeData(
      elevation: 0,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      color: colorScheme.surfaceContainerHighest,
      margin: EdgeInsets.zero,
    ),
    bottomSheetTheme: BottomSheetThemeData(
      modalBarrierColor: Colors.black54,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
      ),
      backgroundColor: colorScheme.surface,
      elevation: 8,
      showDragHandle: true,
      dragHandleSize: const Size(36, 4),
      dragHandleColor: colorScheme.onSurfaceVariant.withValues(alpha: 0.4),
    ),
    floatingActionButtonTheme: FloatingActionButtonThemeData(
      backgroundColor: colorScheme.primary,
      foregroundColor: colorScheme.onPrimary,
      elevation: 4,
      focusElevation: 6,
      hoverElevation: 6,
      highlightElevation: 8,
      shape: const CircleBorder(),
      extendedPadding: const EdgeInsets.symmetric(horizontal: 24),
    ),
    chipTheme: ChipThemeData(
      backgroundColor: colorScheme.surfaceVariant,
      selectedColor: colorScheme.primaryContainer,
      labelStyle: GoogleFonts.inter(
        fontSize: 12,
        fontWeight: FontWeight.w600,
        color: colorScheme.onSurface,
      ),
      secondaryLabelStyle: GoogleFonts.inter(
        fontSize: 12,
        fontWeight: FontWeight.w600,
        color: colorScheme.onPrimaryContainer,
      ),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(18)),
      side: BorderSide.none,
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
    ),
    dividerTheme: DividerThemeData(
      color: colorScheme.outline,
      thickness: 1,
      space: 1,
    ),
    listTileTheme: ListTileThemeData(
      contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      tileColor: colorScheme.surface,
    ),
  );
}

extension ColorSchemeExtension on ColorScheme {
  Color get clusterLow => const Color(0xFFFF6B35);
  Color get clusterMedium => const Color(0xFFFF9F1C);
  Color get clusterHigh => const Color(0xFFFF3D00);
  Color get districtSelectedBorder => const Color(0xFFFF6B35);
  Color get districtSelectedFill => const Color(0x1EFF6B35);
}