import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:google_fonts/google_fonts.dart';

import 'app_theme.dart';

/// Primary button with consistent styling.
class LyraPrimaryButton extends StatelessWidget {
  const LyraPrimaryButton({
    super.key,
    required this.text,
    this.onPressed,
    this.isLoading = false,
    this.isEnabled = true,
    this.height,
    this.width,
    this.backgroundColor,
    this.foregroundColor,
    this.borderRadius,
    this.icon,
  });

  final String text;
  final VoidCallback? onPressed;
  final bool isLoading;
  final bool isEnabled;
  final double? height;
  final double? width;
  final Color? backgroundColor;
  final Color? foregroundColor;
  final double? borderRadius;
  final IconData? icon;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: width ?? double.infinity,
      height: height ?? 48.h,
      child: ElevatedButton(
        onPressed: isEnabled && !isLoading ? onPressed : null,
        style: ElevatedButton.styleFrom(
          backgroundColor: backgroundColor ?? LyraColors.primary,
          foregroundColor: foregroundColor ?? Colors.white,
          disabledBackgroundColor: LyraColors.disabled,
          disabledForegroundColor: LyraColors.textSecondary,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(borderRadius?.r ?? 16.r),
          ),
          elevation: 0,
        ),
        child: isLoading
            ? SizedBox(
                width: 24.w,
                height: 24.w,
                child: CircularProgressIndicator(
                  strokeWidth: 2.5,
                  valueColor: AlwaysStoppedAnimation<Color>(
                    foregroundColor ?? Colors.white,
                  ),
                ),
              )
            : Row(
                mainAxisAlignment: MainAxisAlignment.center,
                mainAxisSize: MainAxisSize.min,
                children: [
                  if (icon != null) ...[
                    Icon(icon, size: 20.w),
                    SizedBox(width: 8.w),
                  ],
                  Text(
                    text,
                    style: GoogleFonts.poppins(
                      fontSize: 16.sp,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ],
              ),
      ),
    );
  }
}

/// Secondary/outlined button.
class LyraSecondaryButton extends StatelessWidget {
  const LyraSecondaryButton({
    super.key,
    required this.text,
    this.onPressed,
    this.isLoading = false,
    this.isEnabled = true,
    this.height,
    this.width,
    this.borderColor,
    this.textColor,
    this.borderRadius,
    this.icon,
  });

  final String text;
  final VoidCallback? onPressed;
  final bool isLoading;
  final bool isEnabled;
  final double? height;
  final double? width;
  final Color? borderColor;
  final Color? textColor;
  final double? borderRadius;
  final IconData? icon;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: width ?? double.infinity,
      height: height ?? 48.h,
      child: OutlinedButton(
        onPressed: isEnabled && !isLoading ? onPressed : null,
        style: OutlinedButton.styleFrom(
          foregroundColor: textColor ?? LyraColors.primary,
          side: BorderSide(
            color: isEnabled
                ? (borderColor ?? LyraColors.primary)
                : LyraColors.disabled,
            width: 1.5,
          ),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(borderRadius?.r ?? 16.r),
          ),
          elevation: 0,
        ),
        child: isLoading
            ? SizedBox(
                width: 24.w,
                height: 24.w,
                child: CircularProgressIndicator(
                  strokeWidth: 2.5,
                  valueColor: AlwaysStoppedAnimation<Color>(
                    textColor ?? LyraColors.primary,
                  ),
                ),
              )
            : Row(
                mainAxisAlignment: MainAxisAlignment.center,
                mainAxisSize: MainAxisSize.min,
                children: [
                  if (icon != null) ...[
                    Icon(icon, size: 20.w),
                    SizedBox(width: 8.w),
                  ],
                  Text(
                    text,
                    style: GoogleFonts.poppins(
                      fontSize: 16.sp,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ],
              ),
      ),
    );
  }
}

/// Text button.
class LyraTextButton extends StatelessWidget {
  const LyraTextButton({
    super.key,
    required this.text,
    this.onPressed,
    this.textColor,
    this.icon,
  });

  final String text;
  final VoidCallback? onPressed;
  final Color? textColor;
  final IconData? icon;

  @override
  Widget build(BuildContext context) {
    return TextButton(
      onPressed: onPressed,
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          if (icon != null) ...[
            Icon(icon, size: 18.w, color: textColor ?? LyraColors.primary),
            SizedBox(width: 6.w),
          ],
          Text(
            text,
            style: GoogleFonts.poppins(
              fontSize: 14.sp,
              fontWeight: FontWeight.w600,
              color: textColor ?? LyraColors.primary,
            ),
          ),
        ],
      ),
    );
  }
}

/// Social login button (Google, Apple, etc.)
class LyraSocialButton extends StatelessWidget {
  const LyraSocialButton({
    super.key,
    required this.label,
    required this.onTap,
    this.icon,
    this.iconWidget,
    this.iconColor,
    this.height,
  });

  final String label;
  final VoidCallback onTap;
  final IconData? icon;
  final Widget? iconWidget;
  final Color? iconColor;
  final double? height;

  /// Google sign in button
  factory LyraSocialButton.google({
    required VoidCallback onTap,
    String label = 'Google',
  }) {
    return LyraSocialButton(
      label: label,
      onTap: onTap,
      iconWidget: Text(
        'G',
        style: GoogleFonts.poppins(
          fontSize: 20.sp,
          fontWeight: FontWeight.w700,
          color: Colors.red,
        ),
      ),
    );
  }

  /// Apple sign in button
  factory LyraSocialButton.apple({
    required VoidCallback onTap,
    String label = 'Apple',
  }) {
    return LyraSocialButton(
      label: label,
      onTap: onTap,
      icon: Icons.apple,
      iconColor: Colors.black,
    );
  }

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        height: height ?? 48.h,
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(16.r),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.04),
              blurRadius: 10,
              offset: const Offset(0, 2),
            ),
          ],
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            if (iconWidget != null)
              iconWidget!
            else if (icon != null)
              Icon(icon, size: 24.w, color: iconColor ?? Colors.black),
            SizedBox(width: 8.w),
            Text(
              label,
              style: GoogleFonts.poppins(
                fontSize: 14.sp,
                fontWeight: FontWeight.w500,
                color: LyraColors.textPrimary,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

/// Icon button with optional badge.
class LyraIconButton extends StatelessWidget {
  const LyraIconButton({
    super.key,
    required this.icon,
    this.onTap,
    this.badge,
    this.size,
    this.iconSize,
    this.backgroundColor,
    this.iconColor,
    this.borderColor,
    this.badgeColor, required Null Function() onPressed,
  });

  final IconData icon;
  final VoidCallback? onTap;
  final int? badge;
  final double? size;
  final double? iconSize;
  final Color? backgroundColor;
  final Color? iconColor;
  final Color? borderColor;
  final Color? badgeColor;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Stack(
        children: [
          Container(
            padding: EdgeInsets.all(size ?? 10.w),
            decoration: BoxDecoration(
              color: backgroundColor ?? LyraColors.surface,
              borderRadius: BorderRadius.circular(12.r),
              border: Border.all(color: borderColor ?? LyraColors.disabled),
            ),
            child: Icon(
              icon,
              size: iconSize ?? 22.w,
              color: iconColor ?? LyraColors.textPrimary,
            ),
          ),
          if (badge != null && badge! > 0)
            Positioned(
              right: 0,
              top: 0,
              child: Container(
                padding: EdgeInsets.all(4.w),
                decoration: BoxDecoration(
                  color: badgeColor ?? LyraColors.primary,
                  shape: BoxShape.circle,
                ),
                child: Text(
                  '$badge',
                  style: GoogleFonts.poppins(
                    fontSize: 9.sp,
                    fontWeight: FontWeight.w600,
                    color: LyraColors.textInverted,
                  ),
                ),
              ),
            ),
        ],
      ),
    );
  }
}

/// Floating action button style.
class LyraFab extends StatelessWidget {
  const LyraFab({
    super.key,
    required this.icon,
    this.onPressed,
    this.backgroundColor,
    this.iconColor,
    this.size,
  });

  final IconData icon;
  final VoidCallback? onPressed;
  final Color? backgroundColor;
  final Color? iconColor;
  final double? size;

  @override
  Widget build(BuildContext context) {
    return FloatingActionButton(
      onPressed: onPressed,
      backgroundColor: backgroundColor ?? LyraColors.primary,
      elevation: 4,
      child: Icon(icon, color: iconColor ?? Colors.white, size: size ?? 24.w),
    );
  }
}
