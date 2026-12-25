import 'package:flutter/material.dart';
import '../app_decorations.dart';
import '../app_colors.dart';
import '../app_spacing.dart';

class PremiumCard extends StatelessWidget {
  final Widget child;
  final VoidCallback? onTap;
  final EdgeInsetsGeometry padding;
  const PremiumCard(
      {super.key,
      required this.child,
      this.onTap,
      this.padding = const EdgeInsets.all(18)});
  @override
  Widget build(BuildContext context) => Container(
        decoration: AppDecorations.card(context),
        child: Material(
            color: Colors.transparent,
            borderRadius: BorderRadius.circular(AppSpacing.radius),
            clipBehavior: Clip.antiAlias,
            child: InkWell(
                onTap: onTap, child: Padding(padding: padding, child: child))),
      );
}

class PremiumButton extends StatelessWidget {
  final String text;
  final VoidCallback? onPressed;
  final IconData icon;
  const PremiumButton(
      {super.key,
      required this.text,
      required this.onPressed,
      this.icon = Icons.add_rounded});
  @override
  Widget build(BuildContext context) => FilledButton.icon(
      onPressed: onPressed, icon: Icon(icon), label: Text(text));
}

class PremiumTextField extends StatelessWidget {
  final TextEditingController controller;
  final String label;
  final IconData icon;
  final String? Function(String?)? validator;
  const PremiumTextField(
      {super.key,
      required this.controller,
      required this.label,
      required this.icon,
      this.validator});
  @override
  Widget build(BuildContext context) => TextFormField(
        controller: controller,
        textCapitalization: TextCapitalization.sentences,
        decoration: InputDecoration(labelText: label, prefixIcon: Icon(icon)),
        validator: validator,
      );
}

class MobileHeaderInset extends InheritedWidget {
  const MobileHeaderInset({super.key, required super.child});
  @override
  bool updateShouldNotify(MobileHeaderInset oldWidget) => false;
}

class PageBody extends StatelessWidget {
  final List<Widget> children;
  const PageBody({super.key, required this.children});
  @override
  Widget build(BuildContext context) => SafeArea(
        top: false,
        child: Center(
            child: ConstrainedBox(
                constraints:
                    const BoxConstraints(maxWidth: AppSpacing.maxWidth),
                child: ListView.builder(
                    padding: EdgeInsets.fromLTRB(
                        20,
                        context.dependOnInheritedWidgetOfExactType<
                                    MobileHeaderInset>() ==
                                null
                            ? 16
                            : 92,
                        20,
                        32),
                    itemCount: children.length,
                    itemBuilder: (context, index) => children[index]))),
      );
}

class PageHeading extends StatelessWidget {
  final IconData? icon;
  final String title;
  final String subtitle;
  final Widget? action;
  const PageHeading(
      {super.key,
      this.icon,
      required this.title,
      required this.subtitle,
      this.action});
  @override
  Widget build(BuildContext context) =>
      Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
        Row(children: [
          if (icon != null) ...[AccentIcon(icon!), const SizedBox(width: 12)],
          Expanded(
              child: Text(title,
                  style: Theme.of(context).textTheme.headlineLarge)),
        ]),
        const SizedBox(height: 6),
        Text(subtitle,
            style: TextStyle(
                color: Theme.of(context).colorScheme.onSurfaceVariant)),
        if (action != null) ...[const SizedBox(height: 14), action!],
      ]);
}

class SectionTitle extends StatelessWidget {
  final String title;
  final Widget? action;
  final Widget? leading;
  const SectionTitle(this.title, {super.key, this.action, this.leading});
  @override
  Widget build(BuildContext context) => Padding(
      padding: const EdgeInsets.only(top: 24, bottom: 12),
      child: Row(children: [
        if (leading != null) ...[leading!, const SizedBox(width: 8)],
        Expanded(
            child: Text(title, style: Theme.of(context).textTheme.titleLarge)),
        if (action != null) action!,
      ]));
}

class AccentIcon extends StatelessWidget {
  final IconData icon;
  final Color? color;
  const AccentIcon(this.icon, {super.key, this.color});
  @override
  Widget build(BuildContext context) {
    final tint = color ?? Theme.of(context).colorScheme.primary;
    return Container(
        width: 46,
        height: 46,
        decoration: BoxDecoration(
            gradient: LinearGradient(
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
                colors: [tint.withAlpha(54), tint.withAlpha(15)]),
            border: Border.all(color: tint.withAlpha(65)),
            boxShadow: [BoxShadow(color: tint.withAlpha(20), blurRadius: 14)],
            borderRadius: BorderRadius.circular(15)),
        child: Icon(icon, color: tint));
  }
}

class PremiumAvatar extends StatelessWidget {
  final String name;
  const PremiumAvatar(this.name, {super.key});
  @override
  Widget build(BuildContext context) {
    final words =
        name.trim().split(RegExp(r'\s+')).where((w) => w.isNotEmpty).toList();
    final initials =
        words.take(2).map((w) => w.characters.first.toUpperCase()).join();
    final palette = [
      AppColors.violet,
      const Color(0xFF167B78),
      const Color(0xFFB54C65),
      const Color(0xFF5B6FC7)
    ];
    final color =
        palette[name.codeUnits.fold(0, (a, b) => a + b) % palette.length];
    return CircleAvatar(
        radius: 23,
        backgroundColor: color,
        foregroundColor: Colors.white,
        child: Text(initials,
            style: const TextStyle(fontWeight: FontWeight.w800)));
  }
}

class PremiumBadge extends StatelessWidget {
  final String label;
  final Color color;
  const PremiumBadge({super.key, required this.label, required this.color});
  @override
  Widget build(BuildContext context) {
    final dark = Theme.of(context).brightness == Brightness.dark;
    return Container(
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
        decoration: BoxDecoration(
            color: color.withOpacity(dark ? .18 : .11),
            borderRadius: BorderRadius.circular(20)),
        child: Text(label,
            style: TextStyle(
                color: color, fontWeight: FontWeight.w700, fontSize: 12)));
  }
}

class EmptyState extends StatelessWidget {
  final IconData icon;
  final String title;
  final String message;
  final Widget? action;
  const EmptyState(
      {super.key,
      this.icon = Icons.auto_awesome_rounded,
      required this.title,
      required this.message,
      this.action});
  @override
  Widget build(BuildContext context) => PremiumCard(
          child: Column(children: [
        AccentIcon(icon),
        const SizedBox(height: 12),
        Text(title,
            style: Theme.of(context).textTheme.titleLarge,
            textAlign: TextAlign.center),
        const SizedBox(height: 8),
        Text(message, textAlign: TextAlign.center),
        if (action != null) ...[const SizedBox(height: 16), action!],
      ]));
}

class StatTile extends StatelessWidget {
  final String label;
  final int value;
  final IconData icon;
  final Color color;
  const StatTile(
      {super.key,
      required this.label,
      required this.value,
      required this.icon,
      required this.color});
  @override
  Widget build(BuildContext context) => PremiumCard(
          child:
              Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
        AccentIcon(icon, color: color),
        const SizedBox(height: 12),
        TweenAnimationBuilder<double>(
          tween: Tween(begin: 0.0, end: value.toDouble()),
          duration: MediaQuery.disableAnimationsOf(context)
              ? Duration.zero
              : const Duration(milliseconds: 450),
          curve: Curves.easeOutCubic,
          builder: (context, number, _) => Text(number.round().toString(),
              style: Theme.of(context)
                  .textTheme
                  .headlineLarge
                  ?.copyWith(color: color)),
        ),
        Text(label,
            style: TextStyle(
                color: Theme.of(context).colorScheme.onSurfaceVariant)),
      ]));
}

class ResponsiveGrid extends StatelessWidget {
  final List<Widget> children;
  final double minTileWidth;
  const ResponsiveGrid(
      {super.key, required this.children, this.minTileWidth = 140});
  @override
  Widget build(BuildContext context) => LayoutBuilder(builder: (context, box) {
        final cols = ((box.maxWidth + 12) / (minTileWidth + 12))
            .floor()
            .clamp(1, 4)
            .toInt();
        final width = (box.maxWidth - 12 * (cols - 1)) / cols;
        return Wrap(
            spacing: 12,
            runSpacing: 12,
            children:
                children.map((w) => SizedBox(width: width, child: w)).toList());
      });
}

class MemberStack extends StatelessWidget {
  final List<String> names;
  const MemberStack(this.names, {super.key});

  @override
  Widget build(BuildContext context) {
    final visible = names.take(4).toList();
    if (visible.isEmpty) return const SizedBox.shrink();
    return FittedBox(
        fit: BoxFit.scaleDown,
        child: Row(children: [
          SizedBox(
              height: 42,
              width: 42 + (visible.length - 1) * 30.0,
              child: Stack(children: [
                for (var i = 0; i < visible.length; i++)
                  Positioned(
                      left: i * 30.0,
                      child: Tooltip(
                          message: visible[i],
                          child: CircleAvatar(
                              radius: 21,
                              backgroundColor:
                                  Theme.of(context).colorScheme.surface,
                              child: SizedBox.square(
                                  dimension: 37,
                                  child: PremiumAvatar(visible[i]))))),
              ])),
          if (names.length > 4)
            Padding(
                padding: const EdgeInsets.only(left: 8),
                child: Text('+${names.length - 4}')),
        ]));
  }
}

Color teamTint(BuildContext context, String name) {
  final colors = [
    Theme.of(context).colorScheme.primary,
    AppColors.info(context),
    AppColors.success(context),
    AppColors.warning(context)
  ];
  return colors[name.codeUnits.fold(0, (a, b) => a + b) % colors.length];
}

// Affiché uniquement pendant le décodage de l’image.
Widget bannerFrame(
    BuildContext context, Widget child, int? frame, bool synchronous) {
  if (synchronous || frame != null) return child;
  return TweenAnimationBuilder<double>(
    tween: Tween(begin: -1.5, end: 1.5),
    duration: MediaQuery.disableAnimationsOf(context)
        ? Duration.zero
        : const Duration(milliseconds: 850),
    builder: (context, x, _) => DecoratedBox(
        decoration: BoxDecoration(
            gradient: LinearGradient(
                begin: Alignment(x - 1, 0),
                end: Alignment(x + 1, 0),
                colors: const [
          Color(0xFF433663),
          Color(0xFF9E90C8),
          Color(0xFF433663)
        ]))),
  );
}
