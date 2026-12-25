import 'package:flutter/material.dart';
import 'app_colors.dart';
import 'app_typography.dart';

class AppTheme {
  static ThemeData light() => _create(Brightness.light);
  static ThemeData dark() => _create(Brightness.dark);
  static ThemeData _create(Brightness brightness) {
    final dark = brightness == Brightness.dark;
    final colors = ColorScheme.fromSeed(
            seedColor: AppColors.violet, brightness: brightness)
        .copyWith(
      primary: dark ? AppColors.lavender : AppColors.violet,
      onPrimary: dark ? AppColors.ink : Colors.white,
      surface: dark ? AppColors.darkSurface : AppColors.lightSurface,
      onSurface: dark ? const Color(0xFFF4F1FF) : AppColors.ink,
      onSurfaceVariant:
          dark ? const Color(0xFFB8B6CC) : const Color(0xFF655F79),
      outlineVariant: dark ? const Color(0xFF38394E) : const Color(0xFFE4E0EE),
    );
    final base = ThemeData(
        useMaterial3: true, brightness: brightness, colorScheme: colors);
    final radius = BorderRadius.circular(18);
    OutlineInputBorder outline(Color color, [double width = 1]) =>
        OutlineInputBorder(
          borderRadius: radius,
          borderSide: BorderSide(color: color, width: width),
        );
    final resting =
        outline(Color.lerp(colors.outlineVariant, colors.primary, .23)!);
    final accent = WidgetStateColor.resolveWith((states) {
      if (states.contains(WidgetState.error)) return colors.error;
      if (states.contains(WidgetState.disabled))
        return colors.onSurface.withAlpha(95);
      return states.contains(WidgetState.focused)
          ? colors.primary
          : colors.onSurfaceVariant;
    });
    final shape = RoundedRectangleBorder(borderRadius: radius);
    const label = TextStyle(fontWeight: FontWeight.w700, letterSpacing: .15);
    return base.copyWith(
      scaffoldBackgroundColor:
          dark ? AppColors.midnight : AppColors.lightCanvas,
      textTheme: AppTypography.apply(base.textTheme),
      appBarTheme: AppBarTheme(
          backgroundColor: colors.surface,
          foregroundColor: colors.onSurface,
          elevation: 0,
          scrolledUnderElevation: 0),
      inputDecorationTheme: InputDecorationTheme(
        filled: true,
        fillColor: WidgetStateColor.resolveWith((states) {
          final active = states.contains(WidgetState.focused);
          final tint = states.contains(WidgetState.error)
              ? colors.error
              : colors.primary;
          return Color.alphaBlend(
            tint.withAlpha(active ? (dark ? 32 : 20) : 9),
            colors.surface,
          );
        }),
        hoverColor: colors.primary.withAlpha(12),
        prefixIconColor: accent,
        floatingLabelStyle: WidgetStateTextStyle.resolveWith(
          (states) => label.copyWith(color: accent.resolve(states)),
        ),
        contentPadding:
            const EdgeInsets.symmetric(horizontal: 16, vertical: 18),
        border: resting,
        enabledBorder: resting,
        disabledBorder: outline(colors.outlineVariant),
        focusedBorder: outline(colors.primary, 2),
        errorBorder: outline(colors.error),
        focusedErrorBorder: outline(colors.error, 2),
      ),
      outlinedButtonTheme: OutlinedButtonThemeData(
        style: OutlinedButton.styleFrom(
          minimumSize: const Size(0, 50),
          shape: shape,
          textStyle: label,
          backgroundColor: colors.primary.withAlpha(14),
          side: BorderSide(color: colors.primary.withAlpha(100)),
        ),
      ),
      filledButtonTheme: FilledButtonThemeData(
        style: FilledButton.styleFrom(
          minimumSize: const Size(0, 52),
          shape: shape,
          textStyle: label,
          elevation: 5,
          shadowColor: colors.primary.withAlpha(155),
        ).copyWith(
          backgroundBuilder: (context, states, child) {
            if (states.contains(WidgetState.disabled)) {
              return child ?? const SizedBox.shrink();
            }
            final lit = states.contains(WidgetState.hovered) ||
                states.contains(WidgetState.focused);
            return AnimatedContainer(
              duration: const Duration(milliseconds: 160),
              decoration: BoxDecoration(
                borderRadius: radius,
                border: Border.all(
                  color: Colors.white.withAlpha(lit ? 155 : 65),
                  strokeAlign: BorderSide.strokeAlignOutside,
                ),
                gradient: LinearGradient(
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                  colors: dark
                      ? const [
                          Color(0xFFD7C6FF),
                          AppColors.lavender,
                          Color(0xFF83DAF4)
                        ]
                      : const [
                          Color(0xFF8043DC),
                          AppColors.violet,
                          Color(0xFF3454BF)
                        ],
                ),
              ),
              child: child,
            );
          },
        ),
      ),
      navigationBarTheme: NavigationBarThemeData(
          backgroundColor: colors.surface,
          indicatorColor: colors.primary.withOpacity(.16),
          elevation: 0),
      navigationRailTheme: NavigationRailThemeData(
          backgroundColor: colors.surface,
          indicatorColor: colors.primary.withOpacity(.16)),
      snackBarTheme: SnackBarThemeData(
          behavior: SnackBarBehavior.floating,
          shape:
              RoundedRectangleBorder(borderRadius: BorderRadius.circular(16))),
    );
  }
}
