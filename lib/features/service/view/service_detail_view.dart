import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import 'package:iconsax/iconsax.dart';

import '../../../core/theme/app_theme.dart';

/// Service detail view showing full service information.
class ServiceDetailView extends StatelessWidget {
  const ServiceDetailView({
    super.key,
    required this.name,
    required this.price,
    required this.imageUrl,
    this.rating,
  });

  final String name;
  final String price;
  final String imageUrl;
  final double? rating;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: LyraColors.background,
      body: CustomScrollView(
        slivers: [
          ServiceDetailAppBar(name: name, imageUrl: imageUrl),
          SliverToBoxAdapter(
            child: Padding(
              padding: EdgeInsets.all(20.w),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  ServiceDetailHeader(name: name, rating: rating),
                  SizedBox(height: 20.h),
                  ServicePriceCard(price: price),
                  SizedBox(height: 24.h),
                  ServiceDescriptionSection(serviceName: name),
                  SizedBox(height: 24.h),
                  const ServiceIncludedSection(),
                  SizedBox(height: 24.h),
                  const ServiceReviewsSection(),
                  SizedBox(height: 100.h),
                ],
              ),
            ),
          ),
        ],
      ),
      bottomNavigationBar: const ServiceDetailBottomBar(),
    );
  }
}

/// Sliver app bar with service image.
class ServiceDetailAppBar extends StatelessWidget {
  const ServiceDetailAppBar({
    super.key,
    required this.name,
    required this.imageUrl,
  });

  final String name;
  final String imageUrl;

  @override
  Widget build(BuildContext context) {
    return SliverAppBar(
      expandedHeight: 280.h,
      pinned: true,
      backgroundColor: LyraColors.surface,
      leading: Padding(
        padding: EdgeInsets.all(8.w),
        child: AppBarCircleButton(
          icon: Icons.arrow_back_ios_new_rounded,
          onPressed: () => context.pop(),
        ),
      ),
      actions: [
        Padding(
          padding: EdgeInsets.all(8.w),
          child: AppBarCircleButton(icon: Iconsax.heart, onPressed: () {}),
        ),
        Padding(
          padding: EdgeInsets.only(right: 8.w),
          child: AppBarCircleButton(icon: Iconsax.share, onPressed: () {}),
        ),
      ],
      flexibleSpace: FlexibleSpaceBar(
        background: Hero(
          tag: 'service_$name',
          child: Image.network(
            imageUrl,
            fit: BoxFit.cover,
            errorBuilder: (_, __, ___) => Container(
              color: LyraColors.disabled.withOpacity(0.3),
              child: Center(
                child: Icon(
                  Icons.home_repair_service_outlined,
                  size: 60.w,
                  color: LyraColors.textSecondary,
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}

/// Circular button for app bar actions.
class AppBarCircleButton extends StatelessWidget {
  const AppBarCircleButton({
    super.key,
    required this.icon,
    required this.onPressed,
  });

  final IconData icon;
  final VoidCallback onPressed;

  @override
  Widget build(BuildContext context) {
    return CircleAvatar(
      backgroundColor: LyraColors.surface,
      child: IconButton(
        onPressed: onPressed,
        icon: Icon(icon, size: 18.w, color: LyraColors.textPrimary),
      ),
    );
  }
}

/// Service header with name and rating.
class ServiceDetailHeader extends StatelessWidget {
  const ServiceDetailHeader({super.key, required this.name, this.rating});

  final String name;
  final double? rating;

  @override
  Widget build(BuildContext context) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(name, style: LyraTextStyles.h3),
              SizedBox(height: 4.h),
              Row(
                children: [
                  Icon(
                    Iconsax.location,
                    size: 16.w,
                    color: LyraColors.textSecondary,
                  ),
                  SizedBox(width: 4.w),
                  Text(
                    'Disponible dans votre zone',
                    style: LyraTextStyles.bodySmall.copyWith(
                      color: LyraColors.textSecondary,
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
        if (rating != null) ServiceRatingBadge(rating: rating!),
      ],
    );
  }
}

/// Rating badge widget.
class ServiceRatingBadge extends StatelessWidget {
  const ServiceRatingBadge({super.key, required this.rating});

  final double rating;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.symmetric(horizontal: 12.w, vertical: 6.h),
      decoration: BoxDecoration(
        color: LyraColors.accent.withOpacity(0.1),
        borderRadius: BorderRadius.circular(20.r),
      ),
      child: Row(
        children: [
          Icon(Icons.star_rounded, size: 18.w, color: LyraColors.accent),
          SizedBox(width: 4.w),
          Text(rating.toStringAsFixed(1), style: LyraTextStyles.labelLarge),
        ],
      ),
    );
  }
}

/// Price card widget.
class ServicePriceCard extends StatelessWidget {
  const ServicePriceCard({super.key, required this.price});

  final String price;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.all(16.w),
      decoration: BoxDecoration(
        color: LyraColors.primary.withOpacity(0.08),
        borderRadius: BorderRadius.circular(16.r),
        border: Border.all(color: LyraColors.primary.withOpacity(0.2)),
      ),
      child: Row(
        children: [
          Container(
            padding: EdgeInsets.all(12.w),
            decoration: BoxDecoration(
              color: LyraColors.primary.withOpacity(0.15),
              borderRadius: BorderRadius.circular(12.r),
            ),
            child: Icon(Iconsax.money, size: 24.w, color: LyraColors.primary),
          ),
          SizedBox(width: 16.w),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Tarif horaire',
                  style: LyraTextStyles.bodySmall.copyWith(
                    color: LyraColors.textSecondary,
                  ),
                ),
                Text(
                  price,
                  style: LyraTextStyles.h4.copyWith(
                    color: LyraColors.primary,
                    fontWeight: FontWeight.w700,
                  ),
                ),
              ],
            ),
          ),
          const BestPriceBadge(),
        ],
      ),
    );
  }
}

/// Best price badge.
class BestPriceBadge extends StatelessWidget {
  const BestPriceBadge({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.symmetric(horizontal: 12.w, vertical: 6.h),
      decoration: BoxDecoration(
        color: LyraColors.success.withOpacity(0.1),
        borderRadius: BorderRadius.circular(20.r),
      ),
      child: Text(
        'Meilleur prix',
        style: LyraTextStyles.labelSmall.copyWith(
          color: LyraColors.success,
          fontWeight: FontWeight.w600,
        ),
      ),
    );
  }
}

/// Description section.
class ServiceDescriptionSection extends StatelessWidget {
  const ServiceDescriptionSection({super.key, required this.serviceName});

  final String serviceName;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text('Description', style: LyraTextStyles.h5),
        SizedBox(height: 8.h),
        Text(
          'Service professionnel de $serviceName à domicile. '
          'Nos experts qualifiés interviennent rapidement pour '
          'résoudre tous vos problèmes avec efficacité et professionnalisme.',
          style: LyraTextStyles.bodyMedium.copyWith(
            color: LyraColors.textSecondary,
            height: 1.6,
          ),
        ),
      ],
    );
  }
}

/// What's included section.
class ServiceIncludedSection extends StatelessWidget {
  const ServiceIncludedSection({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text('Ce qui est inclus', style: LyraTextStyles.h5),
        SizedBox(height: 12.h),
        const IncludedItem(
          label: 'Diagnostic complet',
          icon: Iconsax.search_status,
        ),
        const IncludedItem(label: 'Intervention rapide', icon: Iconsax.timer_1),
        const IncludedItem(
          label: 'Garantie 30 jours',
          icon: Iconsax.shield_tick,
        ),
        const IncludedItem(label: 'Devis gratuit', icon: Iconsax.document_text),
      ],
    );
  }
}

/// Single included item row.
class IncludedItem extends StatelessWidget {
  const IncludedItem({super.key, required this.label, required this.icon});

  final String label;
  final IconData icon;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.only(bottom: 12.h),
      child: Row(
        children: [
          Container(
            padding: EdgeInsets.all(8.w),
            decoration: BoxDecoration(
              color: LyraColors.success.withOpacity(0.1),
              borderRadius: BorderRadius.circular(8.r),
            ),
            child: Icon(icon, size: 18.w, color: LyraColors.success),
          ),
          SizedBox(width: 12.w),
          Text(label, style: LyraTextStyles.bodyMedium),
        ],
      ),
    );
  }
}

/// Reviews section.
class ServiceReviewsSection extends StatelessWidget {
  const ServiceReviewsSection({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text('Avis clients', style: LyraTextStyles.h5),
            LyraTextButton(text: 'Voir tout', onPressed: () {}),
          ],
        ),
        SizedBox(height: 8.h),
        const ServiceReviewCard(
          name: 'Marie L.',
          rating: 5,
          comment:
              'Excellent service, très professionnel et ponctuel. Je recommande vivement!',
          date: 'Il y a 2 jours',
        ),
        SizedBox(height: 12.h),
        const ServiceReviewCard(
          name: 'Pierre D.',
          rating: 4,
          comment: 'Bon travail, intervention rapide et efficace.',
          date: 'Il y a 1 semaine',
        ),
      ],
    );
  }
}

/// Single review card.
class ServiceReviewCard extends StatelessWidget {
  const ServiceReviewCard({
    super.key,
    required this.name,
    required this.rating,
    required this.comment,
    required this.date,
  });

  final String name;
  final int rating;
  final String comment;
  final String date;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.all(16.w),
      decoration: BoxDecoration(
        color: LyraColors.surface,
        borderRadius: BorderRadius.circular(12.r),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.04),
            blurRadius: 8,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              ReviewerAvatar(initial: name[0]),
              SizedBox(width: 10.w),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(name, style: LyraTextStyles.labelLarge),
                    StarRatingRow(rating: rating),
                  ],
                ),
              ),
              Text(
                date,
                style: LyraTextStyles.labelSmall.copyWith(
                  color: LyraColors.textSecondary,
                ),
              ),
            ],
          ),
          SizedBox(height: 10.h),
          Text(
            comment,
            style: LyraTextStyles.bodySmall.copyWith(
              color: LyraColors.textSecondary,
              height: 1.5,
            ),
          ),
        ],
      ),
    );
  }
}

/// Reviewer avatar.
class ReviewerAvatar extends StatelessWidget {
  const ReviewerAvatar({super.key, required this.initial});

  final String initial;

  @override
  Widget build(BuildContext context) {
    return CircleAvatar(
      radius: 18.r,
      backgroundColor: LyraColors.primary.withOpacity(0.1),
      child: Text(
        initial,
        style: LyraTextStyles.labelLarge.copyWith(color: LyraColors.primary),
      ),
    );
  }
}

/// Star rating row.
class StarRatingRow extends StatelessWidget {
  const StarRatingRow({super.key, required this.rating});

  final int rating;

  @override
  Widget build(BuildContext context) {
    return Row(
      children: List.generate(
        5,
        (i) => Icon(
          i < rating ? Icons.star_rounded : Icons.star_outline_rounded,
          size: 14.w,
          color: LyraColors.accent,
        ),
      ),
    );
  }
}

/// Bottom bar with chat and book buttons.
class ServiceDetailBottomBar extends StatelessWidget {
  const ServiceDetailBottomBar({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.all(20.w),
      decoration: BoxDecoration(
        color: LyraColors.surface,
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.06),
            blurRadius: 10,
            offset: const Offset(0, -4),
          ),
        ],
      ),
      child: SafeArea(
        child: Row(
          children: [
            LyraIconButton(
              icon: Iconsax.message,
              onPressed: () {},
              backgroundColor: Colors.transparent,
              iconColor: LyraColors.primary,
              borderColor: LyraColors.primary,
            ),
            SizedBox(width: 12.w),
            Expanded(
              child: LyraPrimaryButton(
                text: 'Réserver maintenant',
                onPressed: () {
                  // TODO: Navigate to booking
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}
