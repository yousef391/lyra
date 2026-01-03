import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';

import '../../../core/routing/routes.dart';
import '../../../core/theme/app_theme.dart';
import 'widgets/widgets.dart';

/// Home content view using widget classes.
class HomeContentView extends StatelessWidget {
  const HomeContentView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: LyraColors.background,
      body: SafeArea(
        child: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Header with location and icons
              const HomeHeader(
                postalCode: 'H2X 1S1',
                address: 'Montréal, Canada',
                notificationBadge: 2,
                cartBadge: 3,
              ),
              SizedBox(height: 16.h),

              // Search bar
              const HomeSearchBar(),
              SizedBox(height: 24.h),

              // Special For You section
              SectionHeader(title: 'Offres Spéciales', onSeeAllTap: () {}),
              SizedBox(height: 12.h),
              PromoBannerCarousel(promos: _getPromos()),
              SizedBox(height: 24.h),

              // Categories section
              SectionHeader(title: 'Catégories', onSeeAllTap: () {}),
              SizedBox(height: 12.h),
              CategoriesList(
                categories: _getCategories(),
                onCategoryTap: (category) {
                  // TODO: Navigate to category
                },
                onSeeAllTap: () {
                  // TODO: Navigate to all categories
                },
              ),
              SizedBox(height: 24.h),

              // Popular Category section
              SectionHeader(title: 'Services Populaires', onSeeAllTap: () {}),
              SizedBox(height: 12.h),
              PopularServicesList(
                services: _getPopularServices(),
                onServiceTap: (service) {
                  context.pushNamed(
                    Routes.serviceDetail.name,
                    extra: {
                      'name': service.name,
                      'price': service.price,
                      'imageUrl': service.imageUrl,
                      'rating': service.rating,
                    },
                  );
                },
              ),
              SizedBox(height: 100.h),
            ],
          ),
        ),
      ),
    );
  }

  List<PromoData> _getPromos() {
    return [
      PromoData(
        title: 'Offre Exclusive',
        subtitle:
            'Service de nettoyage à domicile - profitez de l\'offre de septembre',
        buttonText: 'Réserver',
        gradientColors: [const Color(0xFFFFB347), const Color(0xFFFFCC80)],
        imageUrl:
            'https://images.unsplash.com/photo-1581578731548-c64695cc6952?w=400',
      ),
      PromoData(
        title: '-20% Aujourd\'hui',
        subtitle: 'Services de réparation électrique à domicile',
        buttonText: 'Profiter',
        gradientColors: [LyraColors.primary, const Color(0xFF64B5F6)],
        imageUrl:
            'https://images.unsplash.com/photo-1621905251189-08b45d6a269e?w=400',
      ),
    ];
  }

  List<CategoryData> _getCategories() {
    return [
      CategoryData(
        name: 'Nettoyage',
        icon: Icons.cleaning_services,
        color: LyraColors.primary,
      ),
      const CategoryData(
        name: 'Électricien',
        icon: Icons.electrical_services,
        color: Color(0xFFFF9500),
      ),
      CategoryData(
        name: 'Plombier',
        icon: Icons.plumbing,
        color: LyraColors.success,
      ),
      const CategoryData(
        name: 'Climatisation',
        icon: Icons.ac_unit,
        color: Color(0xFF5AC8FA),
      ),
    ];
  }

  List<PopularServiceData> _getPopularServices() {
    return const [
      PopularServiceData(
        name: 'Nettoyage',
        price: '35€/h',
        imageUrl:
            'https://images.unsplash.com/photo-1581578731548-c64695cc6952?w=200',
        rating: 4.8,
      ),
      PopularServiceData(
        name: 'Plombier',
        price: '40€/h',
        imageUrl:
            'https://images.unsplash.com/photo-1558618666-fcd25c85cd64?w=200',
        rating: 4.5,
      ),
      PopularServiceData(
        name: 'Électricien',
        price: '45€/h',
        imageUrl:
            'https://images.unsplash.com/photo-1621905251189-08b45d6a269e?w=200',
        rating: 4.7,
      ),
    ];
  }
}
