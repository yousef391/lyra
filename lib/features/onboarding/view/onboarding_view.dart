import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import 'package:google_fonts/google_fonts.dart';

import '../../../core/routing/routes.dart';
import '../../../core/theme/app_theme.dart';
import '../model/onboarding_page_model.dart';

/// Main onboarding screen with page view and navigation.
class OnboardingView extends StatefulWidget {
  const OnboardingView({super.key});

  @override
  State<OnboardingView> createState() => _OnboardingViewState();
}

class _OnboardingViewState extends State<OnboardingView> {
  late final PageController _pageController;
  int _currentPage = 0;

  static const List<OnboardingPageModel> _pages = [
    OnboardingPageModel(
      assetPath: 'assets/onboarding/On_1.png',
      title: 'Bienvenue sur\nLyra',
      description: 'Votre marché de confiance pour les services locaux',
    ),
    OnboardingPageModel(
      assetPath: 'assets/onboarding/On_2.png',
      title: 'Trouvez des services\nprès de chez vous',
      description:
          'Découvrez des professionnels de confiance dans votre région',
    ),
    OnboardingPageModel(
      assetPath: 'assets/onboarding/On_3.png',
      title: 'Réservez en toute\nconfiance',
      description: 'Prestataires vérifiés, tarification transparente',
    ),
  ];

  bool get _isLastPage => _currentPage == _pages.length - 1;

  @override
  void initState() {
    super.initState();
    _pageController = PageController();
  }

  @override
  void dispose() {
    _pageController.dispose();
    super.dispose();
  }

  void _onPageChanged(int page) {
    setState(() => _currentPage = page);
  }

  void _goToNextPage() {
    if (_isLastPage) {
      _completeOnboarding();
    } else {
      _pageController.nextPage(
        duration: const Duration(milliseconds: 400),
        curve: Curves.easeInOut,
      );
    }
  }

  void _completeOnboarding() {
    context.goNamed(Routes.login.name);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF5F5F5),
      extendBody: true,
      extendBodyBehindAppBar: true,
      body: Stack(
        clipBehavior: Clip.none,
        children: [
          // Page content
          PageView.builder(
            controller: _pageController,
            itemCount: _pages.length,
            onPageChanged: _onPageChanged,
            clipBehavior: Clip.none,
            itemBuilder: (context, index) {
              return OnboardingPageContent(page: _pages[index]);
            },
          ),
          // Bottom navigation
          Positioned(
            left: 24.w,
            right: 24.w,
            bottom: 50.h,
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                // Page indicators
                Row(
                  children: List.generate(
                    _pages.length,
                    (index) => Container(
                      margin: EdgeInsets.only(right: 8.w),
                      width: _currentPage == index ? 24.w : 8.w,
                      height: 8.h,
                      decoration: BoxDecoration(
                        color: _currentPage == index
                            ? LyraColors.primary
                            : LyraColors.primary.withOpacity(0.3),
                        borderRadius: BorderRadius.circular(4.r),
                      ),
                    ),
                  ),
                ),
                // Next button
                GestureDetector(
                  onTap: _goToNextPage,
                  child: Container(
                    width: 56.w,
                    height: 56.h,
                    decoration: BoxDecoration(
                      color: LyraColors.primary,
                      shape: BoxShape.circle,
                      boxShadow: [
                        BoxShadow(
                          color: LyraColors.primary.withOpacity(0.3),
                          blurRadius: 12,
                          offset: const Offset(0, 4),
                        ),
                      ],
                    ),
                    child: Icon(
                      _isLastPage ? Icons.check : Icons.arrow_forward,
                      color: Colors.white,
                      size: 24.w,
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

/// Onboarding page content widget.
class OnboardingPageContent extends StatelessWidget {
  const OnboardingPageContent({super.key, required this.page});

  final OnboardingPageModel page;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: double.infinity,
      height: double.infinity,
      child: Stack(
        fit: StackFit.expand,
        clipBehavior: Clip.none,
        children: [
          // Main content column
          SafeArea(
            bottom: false,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Logo at top center
                Center(
                  child: Image.asset(
                    'assets/logo.png',
                    width: 120.w,
                    height: 100.h,
                  ),
                ),
                // Text at top left
                Padding(
                  padding: EdgeInsets.only(left: 24.w, right: 100.w),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        page.title,
                        style: GoogleFonts.poppins(
                          fontSize: 30.sp,
                          fontWeight: FontWeight.w900,
                          height: 1.2,
                          color: LyraColors.textPrimary,
                        ),
                        textAlign: TextAlign.left,
                      ),
                      SizedBox(height: 16.h),
                      Text(
                        page.description,
                        style: GoogleFonts.poppins(
                          fontSize: 16.sp,
                          fontWeight: FontWeight.w400,
                          height: 1.5,
                          color: LyraColors.textSecondary,
                        ),
                        textAlign: TextAlign.left,
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
          // Image positioned at bottom - wider than screen to create overflow effect
          Positioned(
            bottom: 0,
            left: -30.w,

            child: Image.asset(
              page.assetPath,
              height: 450.h,
              fit: BoxFit.contain,
              alignment: Alignment.bottomLeft,
            ),
          ),
        ],
      ),
    );
  }
}
