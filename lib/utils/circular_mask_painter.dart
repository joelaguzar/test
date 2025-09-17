import 'package:flutter/material.dart';

class CircularMaskPainter extends CustomPainter {
  final Offset center;
  final double radius;

  CircularMaskPainter({
    required this.center,
    required this.radius,
  });

  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = Colors.white
      ..style = PaintingStyle.fill;

    final fullScreenPath = Path()
      ..addRect(Rect.fromLTWH(0, 0, size.width, size.height));

    final circlePath = Path()
      ..addOval(Rect.fromCircle(center: center, radius: radius));

    final maskPath = Path.combine(
      PathOperation.difference,
      fullScreenPath,
      circlePath,
    );

    canvas.drawPath(maskPath, paint);
  }

  @override
  bool shouldRepaint(CustomPainter oldDelegate) {
    return oldDelegate is CircularMaskPainter &&
        (oldDelegate.center != center || oldDelegate.radius != radius);
  }
}


