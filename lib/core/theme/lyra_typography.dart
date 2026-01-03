import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:google_fonts/google_fonts.dart';

import 'app_theme.dart';

/// App-wide typography styles using Poppins font.
class LyraTextStyles {
  LyraTextStyles._();

  // Headings
  static TextStyle h1 = GoogleFonts.poppins(
    fontSize: 32.sp,
    fontWeight: FontWeight.w700,
    height: 1.2,
    color: LyraColors.textPrimary,
  );

  static TextStyle h2 = GoogleFonts.poppins(
    fontSize: 28.sp,
    fontWeight: FontWeight.w700,
    height: 1.2,
    color: LyraColors.textPrimary,
  );

  static TextStyle h3 = GoogleFonts.poppins(
    fontSize: 24.sp,
    fontWeight: FontWeight.w600,
    height: 1.3,
    color: LyraColors.textPrimary,
  );

  static TextStyle h4 = GoogleFonts.poppins(
    fontSize: 20.sp,
    fontWeight: FontWeight.w600,
    height: 1.3,
    color: LyraColors.textPrimary,
  );

  static TextStyle h5 = GoogleFonts.poppins(
    fontSize: 18.sp,
    fontWeight: FontWeight.w600,
    height: 1.3,
    color: LyraColors.textPrimary,
  );

  static TextStyle h6 = GoogleFonts.poppins(
    fontSize: 16.sp,
    fontWeight: FontWeight.w600,
    height: 1.4,
    color: LyraColors.textPrimary,
  );

  // Body text
  static TextStyle bodyLarge = GoogleFonts.poppins(
    fontSize: 16.sp,
    fontWeight: FontWeight.w400,
    height: 1.5,
    color: LyraColors.textPrimary,
  );

  static TextStyle bodyMedium = GoogleFonts.poppins(
    fontSize: 14.sp,
    fontWeight: FontWeight.w400,
    height: 1.5,
    color: LyraColors.textPrimary,
  );

  static TextStyle bodySmall = GoogleFonts.poppins(
    fontSize: 12.sp,
    fontWeight: FontWeight.w400,
    height: 1.5,
    color: LyraColors.textPrimary,
  );

  // Labels
  static TextStyle labelLarge = GoogleFonts.poppins(
    fontSize: 14.sp,
    fontWeight: FontWeight.w600,
    height: 1.4,
    color: LyraColors.textPrimary,
  );

  static TextStyle labelMedium = GoogleFonts.poppins(
    fontSize: 12.sp,
    fontWeight: FontWeight.w500,
    height: 1.4,
    color: LyraColors.textPrimary,
  );

  static TextStyle labelSmall = GoogleFonts.poppins(
    fontSize: 11.sp,
    fontWeight: FontWeight.w500,
    height: 1.4,
    color: LyraColors.textPrimary,
  );

  // Button text
  static TextStyle buttonLarge = GoogleFonts.poppins(
    fontSize: 16.sp,
    fontWeight: FontWeight.w600,
    height: 1.2,
  );

  static TextStyle buttonMedium = GoogleFonts.poppins(
    fontSize: 14.sp,
    fontWeight: FontWeight.w600,
    height: 1.2,
  );

  static TextStyle buttonSmall = GoogleFonts.poppins(
    fontSize: 12.sp,
    fontWeight: FontWeight.w600,
    height: 1.2,
  );

  // Caption and hints
  static TextStyle caption = GoogleFonts.poppins(
    fontSize: 12.sp,
    fontWeight: FontWeight.w400,
    height: 1.4,
    color: LyraColors.textSecondary,
  );

  static TextStyle hint = GoogleFonts.poppins(
    fontSize: 14.sp,
    fontWeight: FontWeight.w400,
    height: 1.4,
    color: LyraColors.textSecondary,
  );

  // Link text
  static TextStyle link = GoogleFonts.poppins(
    fontSize: 14.sp,
    fontWeight: FontWeight.w600,
    height: 1.4,
    color: LyraColors.primary,
  );
}

/// Reusable text widget with predefined styles.
class LyraText extends StatelessWidget {
  const LyraText(
    this.text, {
    super.key,
    this.style,
    this.color,
    this.textAlign,
    this.maxLines,
    this.overflow,
  });

  final String text;
  final TextStyle? style;
  final Color? color;
  final TextAlign? textAlign;
  final int? maxLines;
  final TextOverflow? overflow;

  /// Heading 1 style
  const LyraText.h1(
    this.text, {
    super.key,
    this.color,
    this.textAlign,
    this.maxLines,
    this.overflow,
  }) : style = null;

  /// Heading 2 style
  const LyraText.h2(
    this.text, {
    super.key,
    this.color,
    this.textAlign,
    this.maxLines,
    this.overflow,
  }) : style = null;

  /// Body large style
  const LyraText.bodyLarge(
    this.text, {
    super.key,
    this.color,
    this.textAlign,
    this.maxLines,
    this.overflow,
  }) : style = null;

  /// Body medium style
  const LyraText.bodyMedium(
    this.text, {
    super.key,
    this.color,
    this.textAlign,
    this.maxLines,
    this.overflow,
  }) : style = null;

  /// Caption style
  const LyraText.caption(
    this.text, {
    super.key,
    this.color,
    this.textAlign,
    this.maxLines,
    this.overflow,
  }) : style = null;

  @override
  Widget build(BuildContext context) {
    final effectiveStyle = style ?? LyraTextStyles.bodyMedium;
    return Text(
      text,
      style: color != null
          ? effectiveStyle.copyWith(color: color)
          : effectiveStyle,
      textAlign: textAlign,
      maxLines: maxLines,
      overflow: overflow,
    );
  }
}
