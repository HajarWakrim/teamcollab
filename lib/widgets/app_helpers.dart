import 'package:flutter/material.dart';

String formatDate(DateTime date) {
  const months = [
    'janv.',
    'févr.',
    'mars',
    'avr.',
    'mai',
    'juin',
    'juil.',
    'août',
    'sept.',
    'oct.',
    'nov.',
    'déc.'
  ];
  return '${date.day} ${months[date.month - 1]} ${date.year}';
}

void feedback(BuildContext context, String message, {bool success = false}) {
  final dark = Theme.of(context).brightness == Brightness.dark;
  final color = success
      ? (dark ? const Color(0xFF087654) : const Color(0xFF55D6B3))
      : (dark ? const Color(0xFFAD253A) : const Color(0xFFFFA9AC));
  ScaffoldMessenger.of(context).showSnackBar(SnackBar(
    backgroundColor: Theme.of(context).colorScheme.inverseSurface,
    content: Row(children: [
      TweenAnimationBuilder<double>(
          duration: const Duration(milliseconds: 220),
          tween: Tween(begin: .7, end: 1.0),
          builder: (_, scale, child) =>
              Transform.scale(scale: scale, child: child),
          child: Icon(
              success
                  ? Icons.check_circle_rounded
                  : Icons.error_outline_rounded,
              color: color,
              size: 22)),
      const SizedBox(width: 10),
      Expanded(child: Text(message)),
    ]),
  ));
}

String? requiredField(String? value) =>
    value == null || value.trim().isEmpty ? 'Ce champ est obligatoire.' : null;
