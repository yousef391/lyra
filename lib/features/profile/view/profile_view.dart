import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:iconsax/iconsax.dart';

import '../../../core/theme/app_theme.dart';

/// Profile page with user info and settings.
class ProfileView extends StatelessWidget {
  const ProfileView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: LyraColors.background,
      body: SingleChildScrollView(
        child: Column(
          children: [
            // Header with purple background
            Container(
              width: double.infinity,
              padding: EdgeInsets.only(bottom: 30.h, left: 20.w, right: 20.w),
              decoration: BoxDecoration(
                color: LyraColors.primary,
                borderRadius: BorderRadius.only(
                  bottomLeft: Radius.circular(24.r),
                  bottomRight: Radius.circular(24.r),
                ),
              ),
              child: SafeArea(
                bottom: false,
                child: Column(
                  children: [
                    // App bar row
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text(
                          'Profil',
                          style: GoogleFonts.poppins(
                            fontSize: 20.sp,
                            fontWeight: FontWeight.w600,
                            color: LyraColors.textInverted,
                          ),
                        ),
                        GestureDetector(
                          onTap: () {
                            // TODO: Settings
                          },
                          child: Container(
                            width: 40.w,
                            height: 40.w,
                            decoration: BoxDecoration(
                              color: LyraColors.textInverted.withOpacity(0.2),
                              borderRadius: BorderRadius.circular(12.r),
                            ),
                            child: Icon(
                              Iconsax.setting_2,
                              size: 22.w,
                              color: LyraColors.textInverted,
                            ),
                          ),
                        ),
                      ],
                    ),
                    SizedBox(height: 24.h),
                    // Profile picture
                    Container(
                      width: 90.w,
                      height: 90.w,
                      decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        border: Border.all(
                          color: LyraColors.textInverted,
                          width: 3,
                        ),
                        image: const DecorationImage(
                          image: NetworkImage(
                            'https://images.unsplash.com/photo-1507003211169-0a1dd7228f2d?w=200',
                          ),
                          fit: BoxFit.cover,
                        ),
                      ),
                    ),
                    SizedBox(height: 12.h),
                    // Name
                    Text(
                      'John Doe',
                      style: GoogleFonts.poppins(
                        fontSize: 20.sp,
                        fontWeight: FontWeight.w600,
                        color: LyraColors.textInverted,
                      ),
                    ),
                    SizedBox(height: 4.h),
                    // Email
                    Text(
                      'john.doe@email.com',
                      style: GoogleFonts.poppins(
                        fontSize: 13.sp,
                        color: LyraColors.textInverted.withOpacity(0.8),
                      ),
                    ),
                  ],
                ),
              ),
            ),
            SizedBox(height: 20.h),
            // Menu sections
            Padding(
              padding: EdgeInsets.symmetric(horizontal: 20.w),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Account section
                  _SectionTitle(title: 'Compte'),
                  SizedBox(height: 12.h),
                  _ProfileMenuCard(
                    items: [
                      _ProfileMenuItem(
                        icon: Iconsax.user_edit,
                        title: 'Modifier le profil',
                        onTap: () {},
                      ),
                      _ProfileMenuItem(
                        icon: Iconsax.location,
                        title: 'Mes adresses',
                        onTap: () {},
                      ),
                      _ProfileMenuItem(
                        icon: Iconsax.card,
                        title: 'Moyens de paiement',
                        onTap: () {},
                      ),
                    ],
                  ),
                  SizedBox(height: 20.h),
                  // Bookings section
                  _SectionTitle(title: 'Réservations'),
                  SizedBox(height: 12.h),
                  _ProfileMenuCard(
                    items: [
                      _ProfileMenuItem(
                        icon: Iconsax.calendar_1,
                        title: 'Mes réservations',
                        onTap: () {},
                      ),
                      _ProfileMenuItem(
                        icon: Iconsax.clock,
                        title: 'Historique des réservations',
                        onTap: () {},
                      ),
                    ],
                  ),
                  SizedBox(height: 20.h),
                  // Support section
                  _SectionTitle(title: 'Assistance'),
                  SizedBox(height: 12.h),
                  _ProfileMenuCard(
                    items: [
                      _ProfileMenuItem(
                        icon: Iconsax.message_question,
                        title: "Centre d'aide",
                        onTap: () {},
                      ),
                      _ProfileMenuItem(
                        icon: Iconsax.info_circle,
                        title: 'À propos',
                        onTap: () {},
                      ),
                      _ProfileMenuItem(
                        icon: Iconsax.document_text,
                        title: 'Conditions générales',
                        onTap: () {},
                      ),
                    ],
                  ),
                  SizedBox(height: 20.h),
                  // Logout button
                  GestureDetector(
                    onTap: () {
                      // TODO: Implement logout
                    },
                    child: Container(
                      width: double.infinity,
                      padding: EdgeInsets.symmetric(vertical: 16.h),
                      decoration: BoxDecoration(
                        color: LyraColors.error.withOpacity(0.1),
                        borderRadius: BorderRadius.circular(12.r),
                      ),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Icon(
                            Iconsax.logout,
                            size: 20.w,
                            color: LyraColors.error,
                          ),
                          SizedBox(width: 8.w),
                          Text(
                            'Déconnexion',
                            style: GoogleFonts.poppins(
                              fontSize: 14.sp,
                              fontWeight: FontWeight.w600,
                              color: LyraColors.error,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                  SizedBox(height: 30.h),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _SectionTitle extends StatelessWidget {
  const _SectionTitle({required this.title});

  final String title;

  @override
  Widget build(BuildContext context) {
    return Text(
      title,
      style: GoogleFonts.poppins(
        fontSize: 16.sp,
        fontWeight: FontWeight.w600,
        color: LyraColors.textPrimary,
      ),
    );
  }
}

class _ProfileMenuCard extends StatelessWidget {
  const _ProfileMenuCard({required this.items});

  final List<_ProfileMenuItem> items;

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: LyraColors.surface,
        borderRadius: BorderRadius.circular(16.r),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.04),
            blurRadius: 10,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Column(
        children: items.asMap().entries.map((entry) {
          final index = entry.key;
          final item = entry.value;
          return Column(
            children: [
              item,
              if (index < items.length - 1)
                Divider(
                  height: 1,
                  color: LyraColors.disabled,
                  indent: 56.w,
                ),
            ],
          );
        }).toList(),
      ),
    );
  }
}

class _ProfileMenuItem extends StatelessWidget {
  const _ProfileMenuItem({
    required this.icon,
    required this.title,
    required this.onTap,
  });

  final IconData icon;
  final String title;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      behavior: HitTestBehavior.opaque,
      child: Padding(
        padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 14.h),
        child: Row(
          children: [
            Container(
              width: 40.w,
              height: 40.w,
              decoration: BoxDecoration(
                color: LyraColors.primary.withOpacity(0.1),
                borderRadius: BorderRadius.circular(10.r),
              ),
              child: Icon(
                icon,
                size: 20.w,
                color: LyraColors.primary,
              ),
            ),
            SizedBox(width: 12.w),
            Expanded(
              child: Text(
                title,
                style: GoogleFonts.poppins(
                  fontSize: 14.sp,
                  fontWeight: FontWeight.w500,
                  color: LyraColors.textPrimary,
                ),
              ),
            ),
            Icon(
              Icons.arrow_forward_ios,
              size: 16.w,
              color: LyraColors.textSecondary,
            ),
          ],
        ),
      ),
    );
  }
}
