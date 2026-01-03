import 'package:flutter/material.dart';

import '../../../../core/theme/app_theme.dart';

/// Gradient background widget used in auth screens.
class AuthGradientBackground extends StatelessWidget {
  const AuthGradientBackground({super.key, required this.child});

  final Widget child;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      height: double.infinity,
      decoration: BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [
            LyraColors.primary,
            LyraColors.primary.withOpacity(0.8),
            const Color(0xFF6B3FA0), // Darker purple
          ],
        ),
      ),
      child: SafeArea(child: child),
    );
  }
}
