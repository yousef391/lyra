import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:google_fonts/google_fonts.dart';

import '../../../../core/theme/app_theme.dart';

/// Model for category data.
class CategoryData {
  const CategoryData({
    required this.name,
    required this.icon,
    required this.color,
  });

  final String name;
  final IconData icon;
  final Color color;
}

/// Single category card widget.
class CategoryCard extends StatelessWidget {
  const CategoryCard({
    super.key,
    required this.name,
    required this.icon,
    required this.iconColor,
    this.onTap,
  });

  final String name;
  final IconData icon;
  final Color iconColor;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Column(
        children: [
          Container(
            width: 60.w,
            height: 60.w,
            decoration: BoxDecoration(
              color: iconColor.withOpacity(0.12),
              borderRadius: BorderRadius.circular(16.r),
            ),
            child: Icon(icon, size: 28.w, color: iconColor),
          ),
          SizedBox(height: 8.h),
          Text(
            name,
            style: GoogleFonts.poppins(
              fontSize: 11.sp,
              fontWeight: FontWeight.w500,
              color: LyraColors.textPrimary,
              height: 1.2,
            ),
            textAlign: TextAlign.center,
            maxLines: 2,
          ),
        ],
      ),
    );
  }
}

/// "See All" button for categories section.
class CategorySeeAllButton extends StatelessWidget {
  const CategorySeeAllButton({super.key, this.onTap});

  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Column(
        children: [
          Container(
            width: 60.w,
            height: 60.w,
            decoration: BoxDecoration(
              color: LyraColors.disabled,
              borderRadius: BorderRadius.circular(16.r),
            ),
            child: Icon(
              Icons.arrow_forward,
              size: 24.w,
              color: LyraColors.textSecondary,
            ),
          ),
          SizedBox(height: 8.h),
          Text(
            'Voir tout',
            style: GoogleFonts.poppins(
              fontSize: 11.sp,
              fontWeight: FontWeight.w500,
              color: LyraColors.textPrimary,
            ),
            textAlign: TextAlign.center,
          ),
        ],
      ),
    );
  }
}

/// Horizontal list of categories.
class CategoriesList extends StatelessWidget {
  const CategoriesList({
    super.key,
    required this.categories,
    this.onCategoryTap,
    this.onSeeAllTap,
    this.showSeeAll = true,
  });

  final List<CategoryData> categories;
  final void Function(CategoryData)? onCategoryTap;
  final VoidCallback? onSeeAllTap;
  final bool showSeeAll;

  @override
  Widget build(BuildContext context) {
    final itemCount = showSeeAll ? categories.length + 1 : categories.length;

    return SizedBox(
      height: 100.h,
      child: ListView.separated(
        scrollDirection: Axis.horizontal,
        padding: EdgeInsets.symmetric(horizontal: 20.w),
        itemCount: itemCount,
        separatorBuilder: (_, __) => SizedBox(width: 16.w),
        itemBuilder: (context, index) {
          if (showSeeAll && index == categories.length) {
            return CategorySeeAllButton(onTap: onSeeAllTap);
          }
          final category = categories[index];
          return CategoryCard(
            name: category.name,
            icon: category.icon,
            iconColor: category.color,
            onTap: () => onCategoryTap?.call(category),
          );
        },
      ),
    );
  }
}
