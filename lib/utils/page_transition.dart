import 'package:flutter/material.dart';

class PageTransition {
  static Future<T?> navigate<T>(
    BuildContext context,
    Widget page,
  ) {
    return Navigator.push<T>(
      context,
      PageRouteBuilder<T>(
        transitionDuration: const Duration(milliseconds: 350),
        reverseTransitionDuration: const Duration(milliseconds: 350),
        pageBuilder: (context, animation, secondaryAnimation) {
          return page;
        },
        transitionsBuilder: (context, animation, secondaryAnimation, child) {
          return FadeTransition(
            opacity: animation.drive(
              CurveTween(curve: Curves.easeInOut),
            ),
            child: child,
          );
        },
      ),
    );
  }
}
