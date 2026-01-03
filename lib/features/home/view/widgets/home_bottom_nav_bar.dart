import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:google_nav_bar/google_nav_bar.dart';
import 'package:iconsax/iconsax.dart';

import '../../../../core/theme/app_theme.dart';

/// Bottom navigation bar for the app using Google Nav Bar.
class HomeBottomNavBar extends StatelessWidget {
  const HomeBottomNavBar({
    super.key,
    required this.currentIndex,
    required this.onTap,
  });

  final int currentIndex;
  final void Function(int) onTap;

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Padding(
        padding: EdgeInsets.symmetric(horizontal: 18.w, vertical: 12.h),
        child: Container(
          decoration: BoxDecoration(
            color: LyraColors.surface,
            borderRadius: BorderRadius.circular(30.r),
            boxShadow: [
              BoxShadow(
                color: Colors.black.withOpacity(0.1),
                blurRadius: 20,
                spreadRadius: 2,
                offset: const Offset(0, 4),
              ),
            ],
          ),
          child: Padding(
            padding: EdgeInsets.symmetric(horizontal: 8.w, vertical: 8.h),
            child: GNav(
              selectedIndex: currentIndex,
              onTabChange: onTap,
              gap: 6.w,
              activeColor: LyraColors.primary,
              iconSize: 18.w,
              padding: EdgeInsets.symmetric(horizontal: 14.w, vertical: 10.h),
              duration: const Duration(milliseconds: 300),
              tabBackgroundColor: LyraColors.primary.withOpacity(0.1),
              color: LyraColors.textSecondary,
              textStyle: TextStyle(
                fontSize: 12.sp,
                fontWeight: FontWeight.w600,
                color: LyraColors.primary,
              ),
              tabs: const [
                GButton(icon: Iconsax.home_2, text: 'Accueil'),
                GButton(icon: Iconsax.discover_1, text: 'Découvrir'),
                GButton(icon: Iconsax.heart, text: 'Favoris'),
                GButton(icon: Iconsax.message, text: 'Messages'),
                GButton(icon: Iconsax.user, text: 'Profil'),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
