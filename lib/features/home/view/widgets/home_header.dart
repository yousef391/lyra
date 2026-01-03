import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:google_fonts/google_fonts.dart';

import '../../../../core/theme/app_theme.dart';

/// Home page header with location display and action buttons.
class HomeHeader extends StatelessWidget {
  const HomeHeader({
    super.key,
    required this.postalCode,
    required this.address,
    this.onNotificationTap,
    this.onCartTap,
    this.notificationBadge,
    this.cartBadge,
  });

  final String postalCode;
  final String address;
  final VoidCallback? onNotificationTap;
  final VoidCallback? onCartTap;
  final int? notificationBadge;
  final int? cartBadge;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: 20.w, vertical: 10.h),
      child: Row(
        children: [
          // Location section
          Expanded(
            child: LocationDisplay(postalCode: postalCode, address: address),
          ),
          // Notification icon
          HomeIconButton(
            icon: Icons.notifications_outlined,
            onTap: onNotificationTap,
            badge: notificationBadge,
          ),

          // Cart icon
        ],
      ),
    );
  }
}

/// Location display widget with icon, postal code and address.
class LocationDisplay extends StatelessWidget {
  const LocationDisplay({
    super.key,
    required this.postalCode,
    required this.address,
  });

  final String postalCode;
  final String address;

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Container(
          padding: EdgeInsets.all(8.w),
          decoration: BoxDecoration(
            color: LyraColors.primary.withOpacity(0.1),
            borderRadius: BorderRadius.circular(10.r),
          ),
          child: Icon(
            Icons.location_on_outlined,
            color: LyraColors.primary,
            size: 20.w,
          ),
        ),
        SizedBox(width: 10.w),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                postalCode,
                style: GoogleFonts.poppins(
                  fontSize: 14.sp,
                  fontWeight: FontWeight.w600,
                  color: LyraColors.textPrimary,
                ),
              ),
              Text(
                address,
                style: GoogleFonts.poppins(
                  fontSize: 11.sp,
                  color: LyraColors.textSecondary,
                ),
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
              ),
            ],
          ),
        ),
      ],
    );
  }
}

/// Icon button with optional badge for home header.
class HomeIconButton extends StatelessWidget {
  const HomeIconButton({super.key, required this.icon, this.onTap, this.badge});

  final IconData icon;
  final VoidCallback? onTap;
  final int? badge;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Stack(
        children: [
          Container(
            padding: EdgeInsets.all(10.w),
            decoration: BoxDecoration(
              color: LyraColors.surface,
              borderRadius: BorderRadius.circular(12.r),
              border: Border.all(color: LyraColors.disabled),
            ),
            child: Icon(icon, size: 22.w, color: LyraColors.textPrimary),
          ),
          if (badge != null && badge! > 0)
            Positioned(
              right: 0,
              top: 0,
              child: Container(
                padding: EdgeInsets.all(4.w),
                decoration: const BoxDecoration(
                  color: LyraColors.primary,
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
