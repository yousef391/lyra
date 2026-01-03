import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:google_fonts/google_fonts.dart';

import '../../../../core/theme/app_theme.dart';

/// Terms and conditions checkbox widget.
class TermsCheckbox extends StatelessWidget {
  const TermsCheckbox({
    super.key,
    required this.value,
    required this.onChanged,
    this.termsText = "J'accepte les ",
    this.termsLinkText = 'Conditions',
    this.andText = ' et la ',
    this.privacyLinkText = 'Politique de confidentialité',
    this.onTermsTap,
    this.onPrivacyTap,
  });

  final bool value;
  final ValueChanged<bool> onChanged;
  final String termsText;
  final String termsLinkText;
  final String andText;
  final String privacyLinkText;
  final VoidCallback? onTermsTap;
  final VoidCallback? onPrivacyTap;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () => onChanged(!value),
      child: Row(
        children: [
          Container(
            width: 22.w,
            height: 22.w,
            decoration: BoxDecoration(
              color: value ? LyraColors.primary : Colors.white,
              borderRadius: BorderRadius.circular(6.r),
              border: Border.all(
                color: value
                    ? LyraColors.primary
                    : LyraColors.textSecondary.withOpacity(0.4),
                width: 1.5,
              ),
            ),
            child: value
                ? Icon(Icons.check, size: 14.w, color: Colors.white)
                : null,
          ),
          SizedBox(width: 10.w),
          Expanded(
            child: RichText(
              text: TextSpan(
                style: GoogleFonts.poppins(
                  fontSize: 13.sp,
                  color: LyraColors.textSecondary,
                ),
                children: [
                  TextSpan(text: termsText),
                  TextSpan(
                    text: termsLinkText,
                    style: TextStyle(
                      color: LyraColors.primary,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  TextSpan(text: andText),
                  TextSpan(
                    text: privacyLinkText,
                    style: TextStyle(
                      color: LyraColors.primary,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}

/// Divider with text in the middle.
class AuthDivider extends StatelessWidget {
  const AuthDivider({super.key, required this.text});

  final String text;

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Expanded(
          child: Divider(color: LyraColors.textSecondary.withOpacity(0.3)),
        ),
        Padding(
          padding: EdgeInsets.symmetric(horizontal: 16.w),
          child: Text(
            text,
            style: GoogleFonts.poppins(
              fontSize: 13.sp,
              color: LyraColors.textSecondary,
            ),
          ),
        ),
        Expanded(
          child: Divider(color: LyraColors.textSecondary.withOpacity(0.3)),
        ),
      ],
    );
  }
}

/// Footer link with text and action link.
class AuthFooterLink extends StatelessWidget {
  const AuthFooterLink({
    super.key,
    required this.text,
    required this.linkText,
    required this.onTap,
  });

  final String text;
  final String linkText;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Text(
          text,
          style: GoogleFonts.poppins(
            fontSize: 14.sp,
            color: LyraColors.textSecondary,
          ),
        ),
        GestureDetector(
          onTap: onTap,
          child: Text(
            linkText,
            style: GoogleFonts.poppins(
              fontSize: 14.sp,
              fontWeight: FontWeight.w600,
              color: LyraColors.primary,
            ),
          ),
        ),
      ],
    );
  }
}
