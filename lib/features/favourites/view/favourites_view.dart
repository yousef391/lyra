import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:iconsax/iconsax.dart';

import '../../../core/theme/app_theme.dart';

/// Favourites page placeholder.
class FavouritesView extends StatelessWidget {
  const FavouritesView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: LyraColors.background,
      appBar: AppBar(
        backgroundColor: LyraColors.surface,
        elevation: 0,
        title: Text(
          'Favoris',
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
              Iconsax.heart,
              size: 80.w,
              color: LyraColors.primary.withOpacity(0.3),
            ),
            SizedBox(height: 16.h),
            Text(
              'Vos favoris',
              style: GoogleFonts.poppins(
                fontSize: 18.sp,
                fontWeight: FontWeight.w600,
                color: LyraColors.textPrimary,
              ),
            ),
            SizedBox(height: 8.h),
            Text(
              'Aucun favori pour le moment',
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
