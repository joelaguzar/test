import 'package:flutter/material.dart';
import 'package:flutteranimationdemo/utils/radial_hero_animation.dart';

class RadialHeroAnimator {
  const RadialHeroAnimator({
    this.duration = const Duration(milliseconds: 600),
    this.reverseDuration = const Duration(milliseconds: 400),
    this.curve = Curves.easeOut,
  });

  final Duration duration;
  final Duration reverseDuration;
  final Curve curve;

  Widget apply({
    required Widget child,
    required Animation<double> animation,
    required Offset center,
  }) {
    final curved = CurvedAnimation(parent: animation, curve: curve);
    return RadialHeroAnimation(
      animation: curved,
      center: center,
      child: child,
    );
  }

  PageRoute<T> buildRoute<T>({
    required Widget page,
    required Offset center,
    RouteSettings? settings,
  }) {
    return PageRouteBuilder<T>(
      settings: settings,
      transitionDuration: duration,
      reverseTransitionDuration: reverseDuration,
      pageBuilder: (context, animation, secondaryAnimation) => page,
      transitionsBuilder: (context, animation, secondaryAnimation, child) {
        return apply(child: child, animation: animation, center: center);
      },
    );
  }
}


