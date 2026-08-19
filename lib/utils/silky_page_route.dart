import 'package:flutter/material.dart';

class SilkyPageRoute<T> extends PageRouteBuilder<T> {
  final Widget page;

  SilkyPageRoute({required this.page})
      : super(
          pageBuilder: (context, animation, secondaryAnimation) => page,
          transitionDuration: const Duration(milliseconds: 380),
          reverseTransitionDuration: const Duration(milliseconds: 300),
          transitionsBuilder: (context, animation, secondaryAnimation, child) {
            final curveAnimation = CurvedAnimation(
              parent: animation,
              curve: Curves.fastOutSlowIn,
              reverseCurve: Curves.easeInCubic,
            );

            return SlideTransition(
              position: Tween<Offset>(
                begin: const Offset(0.06, 0.0),
                end: Offset.zero,
              ).animate(curveAnimation),
              child: FadeTransition(
                opacity: curveAnimation,
                child: child,
              ),
            );
          },
        );
}
