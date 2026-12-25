import '../../screens/contribution_form.dart';
import '../app_animations.dart';
import 'dart:ui' show ImageFilter;
import 'package:flutter/material.dart';
import 'premium_ui.dart' show MobileHeaderInset;

class WorkspaceShell extends StatelessWidget {
  final int selected;
  final ValueChanged<int> onSelected;
  final ThemeMode mode;
  final ValueChanged<ThemeMode> onTheme;
  final Widget child;
  const WorkspaceShell(
      {super.key,
      required this.selected,
      required this.onSelected,
      required this.mode,
      required this.onTheme,
      required this.child});
  static const icons = [
    Icons.space_dashboard_outlined,
    Icons.groups_outlined,
    Icons.calendar_month_outlined,
    Icons.history_rounded
  ];
  static const labels = ['Accueil', 'Équipes', 'Échéances', 'Historique'];
  @override
  Widget build(BuildContext context) {
    final wide = MediaQuery.sizeOf(context).width >= 760;
    return Scaffold(
      body: wide
          ? Row(children: [
              _Sidebar(shell: this),
              Expanded(child: child),
            ])
          : _MobileWorkspace(shell: this),
      bottomNavigationBar: wide ? null : _MobileDock(shell: this),
    );
  }
}

class _Sidebar extends StatefulWidget {
  const _Sidebar({required this.shell});
  final WorkspaceShell shell;

  @override
  State<_Sidebar> createState() => _SidebarState();
}

class _SidebarState extends State<_Sidebar> {
  bool? expanded;
  static const modes = [ThemeMode.light, ThemeMode.dark, ThemeMode.system];
  static const modeIcons = [
    Icons.light_mode_outlined,
    Icons.dark_mode_outlined,
    Icons.devices_rounded
  ];
  static const modeLabels = ['Mode clair', 'Mode sombre', 'Suivre le système'];

  @override
  Widget build(BuildContext context) {
    final shell = widget.shell;
    final theme = Theme.of(context);
    final colors = theme.colorScheme;
    final dark = theme.brightness == Brightness.dark;
    final open = expanded ?? MediaQuery.sizeOf(context).width >= 960;
    final duration = Duration(
        milliseconds: MediaQuery.disableAnimationsOf(context) ? 0 : 210);
    const violet = Color(0xFF7053DB);
    final active = BoxDecoration(
      borderRadius: BorderRadius.circular(32),
      gradient: const LinearGradient(colors: [Color(0xFF795BE5), violet]),
      boxShadow: const [
        BoxShadow(
            color: Color(0x337053DB), blurRadius: 12, offset: Offset(0, 4))
      ],
    );

    Widget line(Widget icon, String title, TextStyle style) => Row(children: [
          SizedBox(width: 48, child: Center(child: icon)),
          if (open)
            Expanded(
                child: Text(title,
                    maxLines: 1,
                    overflow: TextOverflow.fade,
                    softWrap: false,
                    style: style)),
        ]);

    Widget destination(int i) {
      final current = shell.selected == i;
      final ink = current ? Colors.white : colors.onSurface;
      final label = WorkspaceShell.labels[i];
      return Semantics(
        selected: current,
        button: true,
        label: open ? null : label,
        child: Tooltip(
          message: open ? '' : label,
          excludeFromSemantics: true,
          child: AnimatedContainer(
            duration: duration,
            height: 48,
            margin: const EdgeInsets.symmetric(vertical: 3),
            decoration: current
                ? active
                : BoxDecoration(borderRadius: BorderRadius.circular(32)),
            child: Material(
              type: MaterialType.transparency,
              child: InkWell(
                  borderRadius: BorderRadius.circular(32),
                  onTap: () => shell.onSelected(i),
                  child: line(
                      Icon(WorkspaceShell.icons[i], size: 21, color: ink),
                      label,
                      TextStyle(
                          fontSize: 14,
                          fontWeight:
                              current ? FontWeight.w700 : FontWeight.w500,
                          color: ink))),
            ),
          ),
        ),
      );
    }

    Widget modeButton(int i) {
      final current = shell.mode == modes[i];
      return Semantics(
          selected: current,
          child: IconButton(
            tooltip: modeLabels[i],
            onPressed: () => shell.onTheme(modes[i]),
            style: IconButton.styleFrom(
              minimumSize: const Size.square(48),
              backgroundColor: current ? violet : Colors.transparent,
              foregroundColor: current ? Colors.white : colors.onSurfaceVariant,
            ),
            icon: Icon(modeIcons[i], size: 20),
          ));
    }

    return SafeArea(
        right: false,
        child: AnimatedContainer(
          duration: duration,
          curve: Curves.easeOutCubic,
          width: open ? 218 : 76,
          margin: const EdgeInsets.fromLTRB(16, 16, 0, 16),
          padding: const EdgeInsets.symmetric(horizontal: 13, vertical: 16),
          decoration: BoxDecoration(
            color: dark ? const Color(0xFF1D1C30) : const Color(0xFFFBFAFF),
            borderRadius: BorderRadius.circular(24),
            border: Border.all(color: colors.outlineVariant),
            boxShadow: const [
              BoxShadow(
                  color: Color(0x12604B98),
                  blurRadius: 24,
                  offset: Offset(0, 8))
            ],
          ),
          child: LayoutBuilder(builder: (context, bounds) {
            final horizontal = open && bounds.maxWidth >= 144;
            return SingleChildScrollView(
                child: ConstrainedBox(
              constraints: BoxConstraints(minHeight: bounds.maxHeight),
              child: Column(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Column(children: [
                      line(
                          const CircleAvatar(
                              radius: 22,
                              backgroundColor: Color(0xFF19172A),
                              child: Icon(Icons.hub_rounded,
                                  color: Color(0xFFC3ADFF), size: 25)),
                          'TeamCollab',
                          TextStyle(
                              color: colors.onSurface,
                              fontWeight: FontWeight.w800,
                              fontSize: 18)),
                      Align(
                          alignment: Alignment.centerRight,
                          child: IconButton(
                            tooltip:
                                open ? 'Réduire le menu' : 'Développer le menu',
                            onPressed: () => setState(() => expanded = !open),
                            icon: CircleAvatar(
                                radius: 13,
                                backgroundColor: colors.primary.withAlpha(18),
                                child: Icon(
                                    open
                                        ? Icons.chevron_left_rounded
                                        : Icons.chevron_right_rounded,
                                    color: colors.onSurface,
                                    size: 19)),
                          )),
                      for (var i = 0; i < WorkspaceShell.labels.length; i++)
                        destination(i),
                      const SizedBox(height: 28),
                    ]),
                    DecoratedBox(
                      decoration: BoxDecoration(
                          color: colors.primary.withAlpha(14),
                          borderRadius: BorderRadius.circular(28)),
                      child: Flex(
                          direction:
                              horizontal ? Axis.horizontal : Axis.vertical,
                          mainAxisSize: MainAxisSize.min,
                          children: List.generate(modes.length, modeButton)),
                    ),
                  ]),
            ));
          }),
        ));
  }
}

class _MobileWorkspace extends StatefulWidget {
  const _MobileWorkspace({required this.shell});
  final WorkspaceShell shell;
  @override
  State<_MobileWorkspace> createState() => _MobileWorkspaceState();
}

class _MobileWorkspaceState extends State<_MobileWorkspace> {
  final scrolled = <int>{};

  @override
  Widget build(BuildContext context) {
    final index = widget.shell.selected;
    final compact = scrolled.contains(index);
    final dark = Theme.of(context).brightness == Brightness.dark;
    final accent = dark ? const Color(0xFFC3ADFF) : const Color(0xFF6940D5);
    final panel = dark ? const Color(0xFF1D1C30) : const Color(0xFFFBFAFF);
    final radius = BorderRadius.circular(24);
    return SafeArea(
        bottom: false,
        child: Stack(children: [
          Positioned.fill(
              child: NotificationListener<ScrollUpdateNotification>(
            onNotification: (n) {
              if (n.depth == 0 && n.metrics.axis == Axis.vertical) {
                final collapse = n.metrics.pixels > (compact ? 8 : 36);
                if (collapse != scrolled.contains(index)) {
                  setState(() {
                    if (collapse) {
                      scrolled.add(index);
                    } else {
                      scrolled.remove(index);
                    }
                  });
                }
              }
              return false;
            },
            child: MobileHeaderInset(child: widget.shell.child),
          )),
          Positioned(
              top: 8,
              left: 14,
              right: 14,
              child: AnimatedContainer(
                duration: Duration(
                    milliseconds:
                        MediaQuery.disableAnimationsOf(context) ? 0 : 190),
                curve: Curves.easeOutCubic,
                height: compact ? 56 : 68,
                decoration: BoxDecoration(borderRadius: radius, boxShadow: [
                  BoxShadow(
                      color: const Color(0xFF38236F).withAlpha(dark ? 52 : 23),
                      blurRadius: 18,
                      offset: const Offset(0, 6)),
                ]),
                child: ClipRRect(
                    borderRadius: radius,
                    child: BackdropFilter(
                      filter: ImageFilter.blur(sigmaX: 16, sigmaY: 16),
                      child: DecoratedBox(
                        decoration: BoxDecoration(
                            color: panel.withAlpha(compact ? 205 : 232),
                            borderRadius: radius,
                            border: Border.all(
                                color: dark
                                    ? accent.withAlpha(58)
                                    : Colors.white)),
                        child: Material(
                            type: MaterialType.transparency,
                            child: Padding(
                              padding:
                                  const EdgeInsets.symmetric(horizontal: 12),
                              child: Row(children: [
                                const CircleAvatar(
                                    radius: 19,
                                    backgroundColor: Color(0xFF19172A),
                                    child: Icon(Icons.hub_rounded,
                                        color: Color(0xFFC3ADFF), size: 23)),
                                const SizedBox(width: 10),
                                Expanded(
                                    child: Semantics(
                                        header: true,
                                        child: Align(
                                            alignment: Alignment.centerLeft,
                                            child: FittedBox(
                                                fit: BoxFit.scaleDown,
                                                child: Text('TeamCollab',
                                                    style: TextStyle(
                                                        fontSize: 20,
                                                        fontWeight:
                                                            FontWeight.w800,
                                                        letterSpacing: -.6,
                                                        color: dark
                                                            ? Colors.white
                                                            : const Color(
                                                                0xFF19172A))))))),
                                PopupMenuButton<ThemeMode>(
                                    tooltip: 'Choisir le thème',
                                    initialValue: widget.shell.mode,
                                    onSelected: widget.shell.onTheme,
                                    shape: RoundedRectangleBorder(
                                        borderRadius:
                                            BorderRadius.circular(20)),
                                    icon: DecoratedBox(
                                        decoration: BoxDecoration(
                                            shape: BoxShape.circle,
                                            color: accent.withAlpha(29)),
                                        child: Padding(
                                            padding: const EdgeInsets.all(8),
                                            child: AnimatedSwitcher(
                                                transitionBuilder: (child, animation) => FadeTransition(
                                                    opacity: animation,
                                                    child: RotationTransition(
                                                        turns: Tween<double>(begin: -.15, end: 0)
                                                            .animate(animation),
                                                        child: child)),
                                                duration: const Duration(
                                                    milliseconds: 220),
                                                child: Icon(
                                                    Theme.of(context).brightness == Brightness.dark
                                                        ? Icons.dark_mode_rounded
                                                        : Icons.light_mode_rounded,
                                                    size: 20,
                                                    color: accent,
                                                    key: ValueKey(Theme.of(context).brightness))))),
                                    itemBuilder: (context) => [
                                          PopupMenuItem(
                                              value: ThemeMode.light,
                                              child: Row(
                                                  mainAxisSize:
                                                      MainAxisSize.min,
                                                  children: [
                                                    Icon(
                                                        Icons
                                                            .light_mode_rounded,
                                                        color: Theme.of(context)
                                                                    .brightness ==
                                                                Brightness.dark
                                                            ? const Color(
                                                                0xFFFFD078)
                                                            : const Color(
                                                                0xFFAA6100),
                                                        size: 20),
                                                    const SizedBox(width: 10),
                                                    const Flexible(
                                                        child:
                                                            Text('Mode clair'))
                                                  ])),
                                          PopupMenuItem(
                                              value: ThemeMode.dark,
                                              child: Row(
                                                  mainAxisSize:
                                                      MainAxisSize.min,
                                                  children: [
                                                    Icon(
                                                        Icons.dark_mode_rounded,
                                                        color: Theme.of(context)
                                                                    .brightness ==
                                                                Brightness.dark
                                                            ? const Color(
                                                                0xFFC0ADFF)
                                                            : const Color(
                                                                0xFF6940D5),
                                                        size: 20),
                                                    const SizedBox(width: 10),
                                                    const Flexible(
                                                        child:
                                                            Text('Mode sombre'))
                                                  ])),
                                          PopupMenuItem(
                                              value: ThemeMode.system,
                                              child: Row(
                                                  mainAxisSize:
                                                      MainAxisSize.min,
                                                  children: [
                                                    Icon(Icons.devices_rounded,
                                                        color: Theme.of(context)
                                                                    .brightness ==
                                                                Brightness.dark
                                                            ? const Color(
                                                                0xFF58C6E6)
                                                            : const Color(
                                                                0xFF11738B),
                                                        size: 20),
                                                    const SizedBox(width: 10),
                                                    const Flexible(
                                                        child: Text(
                                                            'Suivre le système'))
                                                  ])),
                                        ]),
                              ]),
                            )),
                      ),
                    )),
              )),
        ]));
  }
}

class _MobileDock extends StatelessWidget {
  const _MobileDock({required this.shell});
  final WorkspaceShell shell;

  @override
  Widget build(BuildContext context) {
    final dark = Theme.of(context).brightness == Brightness.dark;
    final accent = dark ? const Color(0xFFAEBBFF) : const Color(0xFF414BC0);
    final muted = dark ? const Color(0xFFB8B6CC) : const Color(0xFF76778F);
    Widget destination(int i) {
      final active = shell.selected == i;
      return Expanded(
          child: Semantics(
              selected: active,
              child: IconButton(
                tooltip: WorkspaceShell.labels[i],
                onPressed: () => shell.onSelected(i),
                icon: Column(mainAxisSize: MainAxisSize.min, children: [
                  Icon(WorkspaceShell.icons[i],
                      size: 25, color: active ? accent : muted),
                  const SizedBox(height: 4),
                  AnimatedContainer(
                      duration: const Duration(milliseconds: 180),
                      height: 3,
                      width: active ? 15 : 0,
                      decoration: BoxDecoration(
                          color: accent,
                          borderRadius: BorderRadius.circular(3))),
                ]),
              )));
    }

    return SafeArea(
        top: false,
        minimum: const EdgeInsets.fromLTRB(14, 0, 14, 12),
        child: SizedBox(
            height: 100,
            child: Stack(alignment: Alignment.topCenter, children: [
              Positioned.fill(
                  top: 30,
                  child: PhysicalShape(
                    clipper: const _DockShape(),
                    clipBehavior: Clip.antiAlias,
                    color: dark ? const Color(0xFF212137) : Colors.white,
                    shadowColor: const Color(0x444751A3),
                    elevation: 8,
                    child: Material(
                        type: MaterialType.transparency,
                        child: Padding(
                          padding: const EdgeInsets.symmetric(horizontal: 6),
                          child: Row(children: [
                            destination(0),
                            destination(1),
                            const SizedBox(width: 80),
                            destination(2),
                            destination(3),
                          ]),
                        )),
                  )),
              Container(
                width: 58,
                height: 58,
                decoration: const BoxDecoration(
                    shape: BoxShape.circle,
                    gradient: LinearGradient(
                        begin: Alignment.topLeft,
                        end: Alignment.bottomRight,
                        colors: [Color(0xFF4141DA), Color(0xFF7296EF)]),
                    boxShadow: [
                      BoxShadow(
                          color: Color(0x664D60E5),
                          blurRadius: 17,
                          offset: Offset(0, 7))
                    ]),
                child: Material(
                    type: MaterialType.transparency,
                    shape: const CircleBorder(),
                    clipBehavior: Clip.antiAlias,
                    child: IconButton(
                      tooltip: 'Nouvelle contribution',
                      icon: const Icon(Icons.add_rounded,
                          size: 34, color: Colors.white),
                      onPressed: () => Navigator.push(context,
                          AppAnimations.form(const ContributionForm())),
                    )),
              ),
            ])));
  }
}

class _DockShape extends CustomClipper<Path> {
  const _DockShape();
  @override
  Path getClip(Size size) {
    final w = size.width;
    final c = w / 2;
    final h = size.height;
    return Path()
      ..moveTo(0, 28)
      ..quadraticBezierTo(0, 0, 28, 0)
      ..lineTo(c - 65, 0)
      ..cubicTo(c - 32, 0, c - 39, 39, c, 39)
      ..cubicTo(c + 39, 39, c + 32, 0, c + 65, 0)
      ..lineTo(w - 28, 0)
      ..quadraticBezierTo(w, 0, w, 28)
      ..lineTo(w, h - 16)
      ..quadraticBezierTo(w, h, w - 16, h)
      ..lineTo(16, h)
      ..quadraticBezierTo(0, h, 0, h - 16)
      ..close();
  }

  @override
  bool shouldReclip(_DockShape oldClipper) => false;
}
