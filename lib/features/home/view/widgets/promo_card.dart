import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:google_fonts/google_fonts.dart';

import '../../../../core/theme/app_theme.dart';

/// Model for promo data.
class PromoData {
  const PromoData({
    required this.title,
    required this.subtitle,
    required this.buttonText,
    required this.gradientColors,
    this.imageUrl,
    this.onButtonTap,
  });

  final String title;
  final String subtitle;
  final String buttonText;
  final List<Color> gradientColors;
  final String? imageUrl;
  final VoidCallback? onButtonTap;
}

/// Promo banner carousel widget.
class PromoBannerCarousel extends StatefulWidget {
  const PromoBannerCarousel({super.key, required this.promos});

  final List<PromoData> promos;

  @override
  State<PromoBannerCarousel> createState() => _PromoBannerCarouselState();
}

class _PromoBannerCarouselState extends State<PromoBannerCarousel> {
  final PageController _pageController = PageController();
  int _currentPage = 0;

  @override
  void dispose() {
    _pageController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        SizedBox(
          height: 160.h,
          child: PageView.builder(
            controller: _pageController,
            onPageChanged: (index) => setState(() => _currentPage = index),
            itemCount: widget.promos.length,
            itemBuilder: (context, index) {
              return PromoCard(promo: widget.promos[index]);
            },
          ),
        ),
        SizedBox(height: 12.h),
        PromoPageIndicator(
          count: widget.promos.length,
          currentIndex: _currentPage,
        ),
      ],
    );
  }
}

/// Single promo card widget.
class PromoCard extends StatelessWidget {
  const PromoCard({super.key, required this.promo});

  final PromoData promo;

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: EdgeInsets.symmetric(horizontal: 20.w),
      decoration: BoxDecoration(
        gradient: LinearGradient(
          colors: promo.gradientColors,
          begin: Alignment.centerLeft,
          end: Alignment.centerRight,
        ),
        borderRadius: BorderRadius.circular(20.r),
      ),
      child: Stack(
        children: [
          Padding(
            padding: EdgeInsets.all(20.w),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text(
                  promo.title,
                  style: GoogleFonts.poppins(
                    fontSize: 20.sp,
                    fontWeight: FontWeight.w700,
                    color: LyraColors.textPrimary,
                  ),
                ),
                SizedBox(height: 6.h),
                SizedBox(
                  width: 180.w,
                  child: Text(
                    promo.subtitle,
                    style: GoogleFonts.poppins(
                      fontSize: 12.sp,
                      color: LyraColors.textPrimary.withOpacity(0.8),
                      height: 1.3,
                    ),
                    maxLines: 2,
                  ),
                ),
                SizedBox(height: 12.h),
                PromoButton(text: promo.buttonText, onTap: promo.onButtonTap),
              ],
            ),
          ),
          if (promo.imageUrl != null)
            Positioned(
              right: 0,
              bottom: 0,
              top: 0,
              child: ClipRRect(
                borderRadius: BorderRadius.only(
                  topRight: Radius.circular(20.r),
                  bottomRight: Radius.circular(20.r),
                ),
                child: Image.network(
                  promo.imageUrl!,
                  width: 130.w,
                  fit: BoxFit.cover,
                  errorBuilder: (_, __, ___) => SizedBox(width: 130.w),
                ),
              ),
            ),
        ],
      ),
    );
  }
}

/// Button for promo card.
class PromoButton extends StatelessWidget {
  const PromoButton({super.key, required this.text, this.onTap});

  final String text;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    return ElevatedButton(
      onPressed: onTap ?? () {},
      style: ElevatedButton.styleFrom(
        backgroundColor: LyraColors.textPrimary,
        foregroundColor: LyraColors.textInverted,
        padding: EdgeInsets.symmetric(horizontal: 20.w, vertical: 10.h),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(10.r),
        ),
        elevation: 0,
      ),
      child: Text(
        text,
        style: GoogleFonts.poppins(
          fontSize: 12.sp,
          fontWeight: FontWeight.w600,
        ),
      ),
    );
  }
}

/// Page indicator for promo carousel.
class PromoPageIndicator extends StatelessWidget {
  const PromoPageIndicator({
    super.key,
    required this.count,
    required this.currentIndex,
  });

  final int count;
  final int currentIndex;

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: List.generate(
        count,
        (index) => AnimatedContainer(
          duration: const Duration(milliseconds: 300),
          margin: EdgeInsets.symmetric(horizontal: 4.w),
          width: currentIndex == index ? 24.w : 8.w,
          height: 8.w,
          decoration: BoxDecoration(
            color: currentIndex == index
                ? LyraColors.primary
                : LyraColors.disabled,
            borderRadius: BorderRadius.circular(4.r),
          ),
        ),
      ),
    );
  }
}
