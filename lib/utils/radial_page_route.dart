import 'package:flutter/material.dart';
import 'package:flutteranimationdemo/utils/radial_hero_animation.dart';

class RadialPageRoute<T> extends PageRouteBuilder<T> {
  final Widget child;
  final Offset? center;

  RadialPageRoute({
    required this.child,
    this.center,
    RouteSettings? settings,
  }) : super(
          pageBuilder: (context, animation, secondaryAnimation) => child,
          settings: settings,
          transitionDuration: const Duration(milliseconds: 600),
          reverseTransitionDuration: const Duration(milliseconds: 400),
          transitionsBuilder: (context, animation, secondaryAnimation, child) {
            return RadialHeroAnimation(
              animation: animation,
              center: center,
              child: child,
            );
          },
        );
}


