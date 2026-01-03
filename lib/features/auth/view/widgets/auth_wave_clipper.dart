import 'package:flutter/material.dart';

/// Custom clipper for auth bottom sheet with wave shape.
class AuthWaveClipper extends CustomClipper<Path> {
  @override
  Path getClip(Size size) {
    final path = Path();

    // Start from top-left with wave
    path.moveTo(0, 50);

    // Create smooth wave curve
    path.quadraticBezierTo(size.width * 0.25, 0, size.width * 0.5, 25);

    path.quadraticBezierTo(size.width * 0.75, 50, size.width, 15);

    // Complete the rectangle
    path.lineTo(size.width, size.height);
    path.lineTo(0, size.height);
    path.close();

    return path;
  }

  @override
  bool shouldReclip(CustomClipper<Path> oldClipper) => false;
}
