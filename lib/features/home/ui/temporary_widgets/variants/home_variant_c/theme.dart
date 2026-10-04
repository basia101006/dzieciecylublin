import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

ThemeData homeVariantCTheme() {
  const brightness = Brightness.light;

  final colorScheme = ColorScheme.fromSeed(
    seedColor: const Color(0xFF1A1A1A),
    brightness: brightness,
  ).copyWith(
    primary: const Color(0xFF1A1A1A),      // Szukam
    secondary: const Color(0xFFFF6B35),     // Daję
    tertiary: const Color(0xFF2E7D32),      // Potrzebuję
    primaryContainer: const Color(0xFFE0E0E0),
    secondaryContainer: const Color(0xFFFFF0EB),
    tertiaryContainer: const Color(0xFFE8F5E9),
    onPrimary: Colors.white,
    onSecondary: Colors.white,
    onTertiary: Colors.white,
    surface: Colors.white,
    surfaceVariant: const Color(0xFFF5F5F5),
    surfaceContainerHighest: const Color(0xFFEEEEEE),
    onSurface: const Color(0xFF1A1A1A),
    onSurfaceVariant: const Color(0xFF757575),
    outline: const Color(0xFFE0E0E0),
    outlineVariant: const Color(0xFFE8E8E8),
  );

  final textTheme = TextTheme(
    displayLarge: GoogleFonts.spaceGrotesk(
      fontSize: 32,
      fontWeight: FontWeight.w700,
      height: 1.2,
      letterSpacing: 0.5,
      color: colorScheme.onSurface,
    ),
    displayMedium: GoogleFonts.spaceGrotesk(
      fontSize: 28,
      fontWeight: FontWeight.w700,
      height: 1.2,
      letterSpacing: 0.5,
      color: colorScheme.onSurface,
    ),
    headlineMedium: GoogleFonts.spaceGrotesk(
      fontSize: 24,
      fontWeight: FontWeight.w700,
      height: 1.3,
      color: colorScheme.onSurface,
    ),
    titleLarge: GoogleFonts.ibmPlexSans(
      fontSize: 18,
      fontWeight: FontWeight.w500,
      height: 1.3,
      color: colorScheme.onSurface,
    ),
    bodyLarge: GoogleFonts.ibmPlexSans(
      fontSize: 16,
      fontWeight: FontWeight.w400,
      height: 1.5,
      color: colorScheme.onSurface,
    ),
    bodyMedium: GoogleFonts.ibmPlexSans(
      fontSize: 14,
      fontWeight: FontWeight.w400,
      height: 1.4,
      color: colorScheme.onSurface,
    ),
    bodySmall: GoogleFonts.ibmPlexSans(
      fontSize: 12,
      fontWeight: FontWeight.w400,
      height: 1.4,
      color: colorScheme.onSurfaceVariant,
    ),
    labelLarge: GoogleFonts.ibmPlexSans(
      fontSize: 16,
      fontWeight: FontWeight.w600,
      height: 1.3,
      color: colorScheme.onSurface,
    ),
  );

  return ThemeData(
    useMaterial3: true,
    colorScheme: colorScheme,
    textTheme: textTheme,
    scaffoldBackgroundColor: colorScheme.surface,
    cardTheme: CardThemeData(
      elevation: 0,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
      color: colorScheme.surfaceVariant,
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
    filledButtonTheme: FilledButtonThemeData(
      style: FilledButton.styleFrom(
        minimumSize: const Size(double.infinity, 56),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
        textStyle: GoogleFonts.ibmPlexSans(
          fontSize: 16,
          fontWeight: FontWeight.w600,
        ),
        padding: const EdgeInsets.symmetric(vertical: 16),
      ),
    ),
    outlinedButtonTheme: OutlinedButtonThemeData(
      style: OutlinedButton.styleFrom(
        minimumSize: const Size(double.infinity, 56),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
        textStyle: GoogleFonts.ibmPlexSans(
          fontSize: 16,
          fontWeight: FontWeight.w600,
        ),
        padding: const EdgeInsets.symmetric(vertical: 16),
        side: BorderSide(color: colorScheme.outline, width: 1.5),
      ),
    ),
    inputDecorationTheme: InputDecorationTheme(
      filled: true,
      fillColor: colorScheme.surfaceVariant,
      border: OutlineInputBorder(
        borderRadius: BorderRadius.circular(12),
        borderSide: BorderSide.none,
      ),
      enabledBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(12),
        borderSide: BorderSide.none,
      ),
      focusedBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(12),
        borderSide: BorderSide(color: colorScheme.primary, width: 2),
      ),
      contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 16),
      hintStyle: GoogleFonts.ibmPlexSans(
        fontSize: 16,
        fontWeight: FontWeight.w400,
        color: colorScheme.onSurfaceVariant.withValues(alpha: 0.6),
      ),
    ),
    chipTheme: ChipThemeData(
      backgroundColor: colorScheme.surfaceVariant,
      selectedColor: colorScheme.primaryContainer,
      disabledColor: colorScheme.surfaceContainerHighest,
      labelStyle: GoogleFonts.ibmPlexSans(
        fontSize: 13,
        fontWeight: FontWeight.w500,
        color: colorScheme.onSurface,
      ),
      secondaryLabelStyle: GoogleFonts.ibmPlexSans(
        fontSize: 13,
        fontWeight: FontWeight.w500,
        color: colorScheme.onPrimaryContainer,
      ),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
      side: BorderSide.none,
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
      pressElevation: 0,
    ),
    dividerTheme: DividerThemeData(
      color: colorScheme.outlineVariant,
      thickness: 1,
      space: 1,
    ),
    progressIndicatorTheme: ProgressIndicatorThemeData(
      color: colorScheme.primary,
      linearTrackColor: colorScheme.surfaceVariant,
      circularTrackColor: colorScheme.surfaceVariant,
    ),
  );
}