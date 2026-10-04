import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

ThemeData homeVariantBTheme() {
  const seedColor = Color(0xFFFF6B35);
  const brightness = Brightness.light;

  final colorScheme = ColorScheme.fromSeed(
    seedColor: seedColor,
    brightness: brightness,
  ).copyWith(
    primary: const Color(0xFFFF6B35),
    primaryContainer: const Color(0xFFFFF0EB),
    onPrimary: Colors.white,
    secondary: const Color(0xFFA8D5BA),
    secondaryContainer: const Color(0xFFE8F5EE),
    onSecondary: const Color(0xFF1B3D28),
    tertiary: const Color(0xFFFF9F1C),
    surface: const Color(0xFDF8F3),
    surfaceVariant: const Color(0xFFF5F0EB),
    surfaceContainer: const Color(0xFFEDE5DD),
    surfaceContainerHighest: const Color(0xFFE4DCD1),
    onSurface: const Color(0xFF2D2A26),
    onSurfaceVariant: const Color(0xFF6B655F),
    outline: const Color(0xFFD4CFC5),
    shadow: const Color(0xFFC9B8A8),
  );

  final textTheme = TextTheme(
    displaySmall: GoogleFonts.dmSans(
      fontSize: 20,
      fontWeight: FontWeight.w700,
      height: 1.4,
      color: colorScheme.onSurface,
    ),
    headlineSmall: GoogleFonts.dmSans(
      fontSize: 18,
      fontWeight: FontWeight.w600,
      height: 1.3,
      color: colorScheme.onSurface,
    ),
    titleMedium: GoogleFonts.nunito(
      fontSize: 14,
      fontWeight: FontWeight.w600,
      height: 1.4,
      color: colorScheme.onSurface,
    ),
    bodyMedium: GoogleFonts.nunito(
      fontSize: 14,
      fontWeight: FontWeight.w400,
      height: 1.4,
      color: colorScheme.onSurface,
    ),
    bodySmall: GoogleFonts.nunito(
      fontSize: 12,
      fontWeight: FontWeight.w400,
      height: 1.4,
      color: colorScheme.onSurfaceVariant,
    ),
    labelLarge: GoogleFonts.nunito(
      fontSize: 13,
      fontWeight: FontWeight.w600,
      height: 1.4,
      color: colorScheme.onSurface,
    ),
    labelSmall: GoogleFonts.nunito(
      fontSize: 11,
      fontWeight: FontWeight.w500,
      height: 1.3,
      color: colorScheme.onSurfaceVariant,
    ),
  );

  return ThemeData(
    useMaterial3: true,
    colorScheme: colorScheme,
    textTheme: textTheme,
    scaffoldBackgroundColor: colorScheme.surface,
    appBarTheme: AppBarTheme(
      backgroundColor: Colors.transparent,
      elevation: 0,
      scrolledUnderElevation: 1,
      surfaceTintColor: colorScheme.surface,
      titleTextStyle: GoogleFonts.dmSans(
        fontSize: 20,
        fontWeight: FontWeight.w700,
        color: colorScheme.onSurface,
      ),
    ),
    cardTheme: CardThemeData(
      elevation: 1,
      shadowColor: colorScheme.shadow,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      color: colorScheme.surface,
      margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 6),
    ),
    chipTheme: ChipThemeData(
      backgroundColor: colorScheme.surfaceVariant,
      selectedColor: colorScheme.primaryContainer,
      disabledColor: colorScheme.surfaceContainerHighest,
      labelStyle: GoogleFonts.nunito(
        fontSize: 13,
        fontWeight: FontWeight.w600,
        color: colorScheme.onSurface,
      ),
      secondaryLabelStyle: GoogleFonts.nunito(
        fontSize: 13,
        fontWeight: FontWeight.w600,
        color: colorScheme.onPrimaryContainer,
      ),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(18)),
      side: BorderSide.none,
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      pressElevation: 0,
    ),
    bottomAppBarTheme: BottomAppBarTheme(
      height: 72,
      elevation: 8,
      surfaceTintColor: colorScheme.surface,
      shadowColor: colorScheme.shadow,
      padding: const EdgeInsets.symmetric(horizontal: 8),
    ),
    floatingActionButtonTheme: FloatingActionButtonThemeData(
      backgroundColor: colorScheme.primary,
      foregroundColor: colorScheme.onPrimary,
      elevation: 4,
      focusElevation: 6,
      hoverElevation: 6,
      highlightElevation: 8,
      shape: const CircleBorder(),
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