import 'package:flutter/material.dart';

/// Model for promotional banners.
class PromoModel {
  const PromoModel({
    required this.id,
    required this.title,
    required this.buttonText,
    required this.gradientStart,
    required this.gradientEnd,
    this.imageUrl,
  });

  final String id;
  final String title;
  final String buttonText;
  final Color gradientStart;
  final Color gradientEnd;
  final String? imageUrl;
}
