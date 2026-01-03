import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:google_fonts/google_fonts.dart';

import '../../../../core/theme/app_theme.dart';

/// Search bar widget for the home page.
class HomeSearchBar extends StatelessWidget {
  const HomeSearchBar({
    super.key,
    this.onTap,
    this.onFilterTap,
    this.hintText = "Rechercher un service...",
  });

  final VoidCallback? onTap;
  final VoidCallback? onFilterTap;
  final String hintText;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: 20.w),
      child: GestureDetector(
        onTap: onTap,
        child: Container(
          height: 50.h,
          decoration: BoxDecoration(
            color: LyraColors.surface,
            borderRadius: BorderRadius.circular(14.r),
            border: Border.all(color: LyraColors.primary.withOpacity(0.3)),
          ),
          child: Row(
            children: [
              SizedBox(width: 16.w),
              Icon(Icons.search, color: LyraColors.primary, size: 22.w),
              SizedBox(width: 12.w),
              Expanded(
                child: Text(
                  hintText,
                  style: GoogleFonts.poppins(
                    fontSize: 14.sp,
                    color: LyraColors.textSecondary,
                  ),
                ),
              ),
              SearchFilterButton(onTap: onFilterTap),
            ],
          ),
        ),
      ),
    );
  }
}

/// Filter button for search bar.
class SearchFilterButton extends StatelessWidget {
  const SearchFilterButton({super.key, this.onTap});

  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: 40.w,
        height: 40.w,
        margin: EdgeInsets.only(right: 6.w),
        decoration: BoxDecoration(
          color: LyraColors.primary.withOpacity(0.1),
          borderRadius: BorderRadius.circular(10.r),
        ),
        child: Icon(Icons.tune, color: LyraColors.primary, size: 20.w),
      ),
    );
  }
}
