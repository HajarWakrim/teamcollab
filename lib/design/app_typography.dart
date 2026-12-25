import 'package:flutter/material.dart';

class AppTypography {
  static TextTheme apply(TextTheme base) => base.copyWith(
    headlineLarge: base.headlineLarge?.copyWith(fontSize: 32, fontWeight: FontWeight.w800, letterSpacing: -1.1, height: 1.15),
    headlineMedium: base.headlineMedium?.copyWith(fontSize: 24, fontWeight: FontWeight.w800, letterSpacing: -.6),
    titleLarge: base.titleLarge?.copyWith(fontSize: 20, fontWeight: FontWeight.w700, letterSpacing: -.35),
    titleMedium: base.titleMedium?.copyWith(fontWeight: FontWeight.w700),
    bodyMedium: base.bodyMedium?.copyWith(height: 1.42),
    labelLarge: base.labelLarge?.copyWith(fontWeight: FontWeight.w700),
  );
}
