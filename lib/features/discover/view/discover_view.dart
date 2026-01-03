import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:iconsax/iconsax.dart';

import '../../../core/theme/app_theme.dart';

/// Discover page placeholder.
class DiscoverView extends StatelessWidget {
  const DiscoverView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: LyraColors.background,
      appBar: AppBar(
        backgroundColor: LyraColors.surface,
        elevation: 0,
        title: Text(
          'Découvrir',
          style: GoogleFonts.poppins(
            fontSize: 20.sp,
            fontWeight: FontWeight.w600,
            color: LyraColors.textPrimary,
          ),
        ),
        centerTitle: true,
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(
              Iconsax.discover_1,
              size: 80.w,
              color: LyraColors.primary.withOpacity(0.3),
            ),
            SizedBox(height: 16.h),
            Text(
              'Découvrir les services',
              style: GoogleFonts.poppins(
                fontSize: 18.sp,
                fontWeight: FontWeight.w600,
                color: LyraColors.textPrimary,
              ),
            ),
            SizedBox(height: 8.h),
            Text(
              'Bientôt disponible...',
              style: GoogleFonts.poppins(
                fontSize: 14.sp,
                color: LyraColors.textSecondary,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
