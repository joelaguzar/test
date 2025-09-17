import 'package:flutter/material.dart';
import 'package:flutteranimationdemo/utils/circular_mask_painter.dart';

class RadialHeroAnimation extends StatelessWidget {
  const RadialHeroAnimation({
    super.key,
    required this.animation,
    required this.child,
    this.center,
  });

  final Animation<double> animation;
  final Widget child;
  final Offset? center;

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: animation,
      builder: (context, child) {
        final screenSize = MediaQuery.of(context).size;
        final animationCenter = center ?? Offset(screenSize.width / 2, screenSize.height / 2);
        final maxRadius = screenSize.width * 1.5;
        final currentRadius = maxRadius * animation.value;
        
        return Stack(
          children: [
            if (child != null) child!,
            if (animation.value < 1.0)
              Positioned.fill(
                child: CustomPaint(
                  painter: CircularMaskPainter(
                    center: animationCenter,
                    radius: currentRadius,
                  ),
                ),
              ),
          ],
        );
      },
      child: child,
    );
  }
}


