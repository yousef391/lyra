import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

// Export all theme components
export 'lyra_buttons.dart';
export 'lyra_text_field.dart';
export 'lyra_typography.dart';

/// Colores de marca.
class LyraColors {
  LyraColors._();

  // Fondo cálido, no blanco frío.
  static const background = Color(0xFFFAF9F6); // Off-White cálido
  static const surface = Colors.white;
  static const header = Color(0xFF2C3E50); // Deep Charcoal
  static const primary = Color(0xFF4A90E2); // Calming Trust Blue
  static const secondaryBorder = Color(0xFF2C3E50); // Charcoal border
  static const accent = Color(0xFFD4AF37); // Warm Gold

  static const success = Color(0xFF50C9A7); // Mint
  static const error = Color(0xFFFF6B6B); // Coral
  static const disabled = Color(0xFFE9ECEF); // Light Grey

  static const textPrimary = Color(0xFF2C3E50); // Charcoal
  static const textSecondary = Color(0xFF5A6C7D); // Dark Gray for secondary
  static const textInverted = Colors.white;
}

class AppTheme {
  AppTheme._();

  static ThemeData get light {
    final base = ThemeData.light(useMaterial3: true);
    // Base Inter para body, Poppins para headings.
    final interBase = GoogleFonts.interTextTheme(base.textTheme);
    final textTheme = interBase.copyWith(
      // App logo / branding
      displayLarge: GoogleFonts.poppins(
        fontWeight: FontWeight.w700,
        fontSize: 24,
        letterSpacing: 0.3,
        color: LyraColors.header,
      ),
      // H1 / Page title
      headlineSmall: GoogleFonts.poppins(
        fontWeight: FontWeight.w600,
        fontSize: 22,
        height: 1.3,
        color: LyraColors.textPrimary,
      ),
      // H2 / Section
      titleLarge: GoogleFonts.poppins(
        fontWeight: FontWeight.w600,
        fontSize: 18,
        height: 1.3,
        color: LyraColors.textPrimary,
      ),
      // Body text
      bodyLarge: GoogleFonts.inter(
        fontWeight: FontWeight.w400,
        fontSize: 16,
        height: 1.6,
        color: LyraColors.textPrimary,
      ),
      // Button text
      labelLarge: GoogleFonts.poppins(
        fontWeight: FontWeight.w600,
        fontSize: 16,
        letterSpacing: 0.4,
        color: LyraColors.textInverted,
      ),
      // Caption / label
      bodyMedium: GoogleFonts.inter(
        fontWeight: FontWeight.w400,
        fontSize: 14,
        height: 1.5,
        color: LyraColors.textSecondary,
      ),
      // Small text (legal, footnotes)
      bodySmall: GoogleFonts.inter(
        fontWeight: FontWeight.w400,
        fontSize: 12,
        height: 1.4,
        color: LyraColors.textSecondary,
      ),
    );

    return base.copyWith(
      scaffoldBackgroundColor: LyraColors.background,
      colorScheme: base.colorScheme.copyWith(
        primary: LyraColors.primary,
        secondary: LyraColors.accent,
        surface: LyraColors.surface,
        error: LyraColors.error,
        onPrimary: LyraColors.textInverted,
        onSecondary: LyraColors.textPrimary,
        onSurface: LyraColors.textPrimary,
        onError: LyraColors.textInverted,
      ),
      appBarTheme: AppBarTheme(
        backgroundColor: LyraColors.header,
        foregroundColor: LyraColors.textInverted,
        elevation: 0,
        centerTitle: false,
        titleTextStyle: textTheme.headlineSmall,
      ),
      cardTheme: CardThemeData(
        color: LyraColors.surface,
        elevation: 0,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
        margin: EdgeInsets.zero,
        shadowColor: Colors.black.withOpacity(0.05),
      ),
      elevatedButtonTheme: ElevatedButtonThemeData(
        style: ElevatedButton.styleFrom(
          backgroundColor: LyraColors.primary,
          foregroundColor: LyraColors.textInverted,
          minimumSize: const Size.fromHeight(48),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(12),
          ),
          elevation: 0,
          textStyle: textTheme.labelLarge,
        ),
      ),
      outlinedButtonTheme: OutlinedButtonThemeData(
        style: OutlinedButton.styleFrom(
          foregroundColor: LyraColors.secondaryBorder,
          side: const BorderSide(color: LyraColors.secondaryBorder, width: 1),
          minimumSize: const Size.fromHeight(48),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(12),
          ),
          textStyle: textTheme.labelLarge?.copyWith(
            color: LyraColors.secondaryBorder,
          ),
        ),
      ),
      textButtonTheme: TextButtonThemeData(
        style: TextButton.styleFrom(
          foregroundColor: LyraColors.primary,
          textStyle: textTheme.labelLarge,
        ),
      ),
      inputDecorationTheme: InputDecorationTheme(
        filled: true,
        fillColor: LyraColors.surface,
        contentPadding: const EdgeInsets.symmetric(
          horizontal: 16,
          vertical: 14,
        ),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(8),
          borderSide: const BorderSide(color: LyraColors.disabled),
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(8),
          borderSide: const BorderSide(color: LyraColors.disabled),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(8),
          borderSide: const BorderSide(color: LyraColors.primary, width: 2),
        ),
        hintStyle: textTheme.bodyMedium,
        labelStyle: textTheme.bodyMedium,
      ),
      textTheme: textTheme,
      dividerColor: LyraColors.disabled,
      checkboxTheme: CheckboxThemeData(
        fillColor: WidgetStateProperty.resolveWith((states) {
          if (states.contains(WidgetState.selected)) {
            return LyraColors.primary;
          }
          return LyraColors.disabled;
        }),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(4)),
      ),
      radioTheme: RadioThemeData(
        fillColor: WidgetStateProperty.all(LyraColors.primary),
      ),
      switchTheme: SwitchThemeData(
        thumbColor: WidgetStateProperty.resolveWith((states) {
          if (states.contains(WidgetState.selected)) {
            return LyraColors.primary;
          }
          return LyraColors.disabled;
        }),
        trackColor: WidgetStateProperty.resolveWith((states) {
          if (states.contains(WidgetState.selected)) {
            return LyraColors.primary.withOpacity(0.35);
          }
          return LyraColors.disabled.withOpacity(0.6);
        }),
      ),
    );
  }
}
