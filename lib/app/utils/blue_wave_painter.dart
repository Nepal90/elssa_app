import 'package:flutter/material.dart';

class BlueWavePainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = const Color(0xFFB5D9FB)
      ..style = PaintingStyle.fill;

    final path = Path();
    path.lineTo(0, size.height - 80);

    // First curve
    path.quadraticBezierTo(
      size.width * 0.16,
      size.height - 30,
      size.width * 0.40,
      size.height - 70,
    );

    // Second curve
    path.quadraticBezierTo(
      size.width * 0.5,
      size.height - 90,
      size.width * 0.66,
      size.height - 60,
    );

    // Third curve
    path.quadraticBezierTo(
      size.width * 0.83,
      size.height - 20,
      size.width,
      size.height - 15,
    );

    path.lineTo(size.width, 0);
    path.close();

    canvas.drawPath(path, paint);
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}
