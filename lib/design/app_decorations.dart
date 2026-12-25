import 'package:flutter/material.dart';
import 'app_spacing.dart';

class AppDecorations {
  static BoxDecoration card(BuildContext context, {Color? color}) {
    final theme = Theme.of(context);
    return BoxDecoration(
      color: color ?? theme.colorScheme.surface,
      borderRadius: BorderRadius.circular(AppSpacing.radius),
      border: Border.all(color: theme.colorScheme.outlineVariant),
      boxShadow: [BoxShadow(color: Colors.black.withOpacity(theme.brightness == Brightness.dark ? .15 : .035), blurRadius: 22, offset: const Offset(0, 8))],
    );
  }
}
