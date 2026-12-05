import 'package:flutter/material.dart';

class CatEarsClipper extends CustomClipper<Path> {
  const CatEarsClipper();

  @override
  Path getClip(Size size) {
    const earH = 40.0;
    const earW = 70.0;
    final w = size.width;
    final h = size.height;
    return Path()
      ..moveTo(0, h)
      ..lineTo(0, earH + 24)
      ..quadraticBezierTo(2, 4, 24, 2)
      ..quadraticBezierTo(46, 6, earW, earH)
      ..lineTo(w - earW, earH)
      ..quadraticBezierTo(w - 46, 6, w - 24, 2)
      ..quadraticBezierTo(w - 2, 4, w, earH + 24)
      ..lineTo(w, h)
      ..close();
  }

  @override
  bool shouldReclip(covariant CustomClipper<Path> oldClipper) => false;
}
