import 'dart:ui' show ImageFilter;
import 'package:flutter/material.dart';

// Transition graphique uniquement, aucune règle métier.
class AppAnimations {
  static Route<T> form<T>(Widget screen) => PageRouteBuilder<T>(
        opaque: false,
        barrierColor: Colors.black26,
        transitionDuration: const Duration(milliseconds: 240),
        pageBuilder: (context, animation, secondaryAnimation) => BackdropFilter(
          filter: ImageFilter.blur(sigmaX: 5, sigmaY: 5),
          child: SafeArea(
              child: Center(
                  child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 12),
            child: ConstrainedBox(
                constraints:
                    const BoxConstraints(maxWidth: 620, maxHeight: 800),
                child: ClipRRect(
                    borderRadius: BorderRadius.circular(26), child: screen)),
          ))),
        ),
        transitionsBuilder: (context, animation, secondaryAnimation, child) =>
            MediaQuery.disableAnimationsOf(context)
                ? child
                : FadeTransition(
                    opacity: animation,
                    child: ScaleTransition(
                        scale: Tween(begin: .97, end: 1.0).animate(animation),
                        child: child)),
      );
  static Route<T> route<T>(Widget screen) => PageRouteBuilder<T>(
        pageBuilder: (context, animation, secondaryAnimation) => screen,
        transitionsBuilder: (context, animation, secondaryAnimation, child) =>
            FadeTransition(
                opacity: animation,
                child: SlideTransition(
                    position:
                        Tween(begin: const Offset(0, .035), end: Offset.zero)
                            .animate(CurvedAnimation(
                                parent: animation, curve: Curves.easeOutCubic)),
                    child: child)),
        transitionDuration: const Duration(milliseconds: 240),
      );
}
