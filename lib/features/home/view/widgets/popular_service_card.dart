import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:google_fonts/google_fonts.dart';

import '../../../../core/theme/app_theme.dart';

/// Model for popular service data.
class PopularServiceData {
  const PopularServiceData({
    required this.name,
    required this.price,
    required this.imageUrl,
    this.rating,
  });

  final String name;
  final String price;
  final String imageUrl;
  final double? rating;
}

/// Single popular service card widget.
class PopularServiceCard extends StatelessWidget {
  const PopularServiceCard({super.key, required this.service, this.onTap});

  final PopularServiceData service;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: 140.w,
        decoration: BoxDecoration(
          color: LyraColors.surface,
          borderRadius: BorderRadius.circular(16.r),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.06),
              blurRadius: 10,
              offset: const Offset(0, 4),
            ),
          ],
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Expanded(
              child: ClipRRect(
                borderRadius: BorderRadius.vertical(top: Radius.circular(16.r)),
                child: Image.network(
                  service.imageUrl,
                  width: double.infinity,
                  fit: BoxFit.cover,
                  errorBuilder: (_, __, ___) => Container(
                    color: LyraColors.disabled.withOpacity(0.3),
                    child: Center(
                      child: Icon(
                        Icons.home_repair_service_outlined,
                        size: 40.w,
                        color: LyraColors.textSecondary,
                      ),
                    ),
                  ),
                ),
              ),
            ),
            Padding(
              padding: EdgeInsets.all(12.w),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    service.name,
                    style: GoogleFonts.poppins(
                      fontSize: 14.sp,
                      fontWeight: FontWeight.w600,
                      color: LyraColors.textPrimary,
                    ),
                  ),
                  SizedBox(height: 4.h),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        service.price,
                        style: GoogleFonts.poppins(
                          fontSize: 13.sp,
                          fontWeight: FontWeight.w600,
                          color: LyraColors.primary,
                        ),
                      ),
                      if (service.rating != null)
                        Row(
                          children: [
                            Icon(
                              Icons.star_rounded,
                              size: 14.w,
                              color: LyraColors.accent,
                            ),
                            SizedBox(width: 2.w),
                            Text(
                              service.rating!.toStringAsFixed(1),
                              style: GoogleFonts.poppins(
                                fontSize: 12.sp,
                                fontWeight: FontWeight.w500,
                                color: LyraColors.textSecondary,
                              ),
                            ),
                          ],
                        ),
                    ],
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

/// Location row for service card.
class ServiceLocationRow extends StatelessWidget {
  const ServiceLocationRow({super.key, required this.location});

  final String location;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.only(top: 4.h),
      child: Row(
        children: [
          Icon(
            Icons.location_on_outlined,
            size: 12.w,
            color: LyraColors.textSecondary,
          ),
          SizedBox(width: 4.w),
          Text(
            location,
            style: GoogleFonts.poppins(
              fontSize: 10.sp,
              color: LyraColors.textSecondary,
            ),
          ),
        ],
      ),
    );
  }
}

/// Rating row for service card.
class ServiceRatingRow extends StatelessWidget {
  const ServiceRatingRow({super.key, required this.rating});

  final double rating;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.only(top: 4.h),
      child: Row(
        children: List.generate(
          5,
          (i) => Icon(
            i < rating.floor() ? Icons.star : Icons.star_border,
            size: 12.w,
            color: LyraColors.accent,
          ),
        ),
      ),
    );
  }
}

/// Horizontal list of popular services.
class PopularServicesList extends StatelessWidget {
  const PopularServicesList({
    super.key,
    required this.services,
    this.onServiceTap,
  });

  final List<PopularServiceData> services;
  final void Function(PopularServiceData)? onServiceTap;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 180.h,
      child: ListView.separated(
        scrollDirection: Axis.horizontal,
        padding: EdgeInsets.symmetric(horizontal: 20.w),
        itemCount: services.length,
        separatorBuilder: (_, __) => SizedBox(width: 12.w),
        itemBuilder: (context, index) {
          final service = services[index];
          return PopularServiceCard(
            service: service,
            onTap: () => onServiceTap?.call(service),
          );
        },
      ),
    );
  }
}
