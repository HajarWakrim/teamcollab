import 'package:flutter/material.dart';

class AppColors {
  static const ink = Color(0xFF17142C);
  static const midnight = Color(0xFF10111F);
  static const lightCanvas = Color(0xFFF5F4FA);
  static const lightSurface = Colors.white;
  static const darkSurface = Color(0xFF1C1D2F);
  static const violet = Color(0xFF6940D5);
  static const lavender = Color(0xFFC0ADFF);
  static const mint = Color(0xFF55D6B3);
  static const amber = Color(0xFFFFC875);
  static const coral = Color(0xFFFF8C8C);
  static const cyan = Color(0xFF58C6E6);
  static bool _dark(BuildContext context) => Theme.of(context).brightness == Brightness.dark;
  static Color info(BuildContext context) => _dark(context) ? cyan : const Color(0xFF11738B);
  static Color warning(BuildContext context) => _dark(context) ? amber : const Color(0xFF995500);
  static Color success(BuildContext context) => _dark(context) ? mint : const Color(0xFF087654);
}
