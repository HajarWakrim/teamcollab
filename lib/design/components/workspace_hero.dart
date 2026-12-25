import 'premium_ui.dart' show bannerFrame;
import 'package:flutter/material.dart';

class WorkspaceHero extends StatelessWidget {
  final int completed;
  final int total;
  const WorkspaceHero(
      {super.key, required this.completed, required this.total});
  @override
  Widget build(BuildContext context) {
    final progress = total == 0 ? 0.0 : completed / total;
    return ClipRRect(
        borderRadius: BorderRadius.circular(28),
        child: Stack(children: [
          Positioned.fill(
              child: Image.asset('assets/images/workspace.png',
                  frameBuilder: bannerFrame,
                  fit: BoxFit.cover,
                  alignment: Alignment.centerRight,
                  errorBuilder: (context, error, stack) =>
                      const ColoredBox(color: Color(0xFF34225F)))),
          Positioned.fill(
              child: DecoratedBox(
                  decoration: BoxDecoration(
                      gradient: LinearGradient(
                          begin: Alignment.centerLeft,
                          end: Alignment.centerRight,
                          colors: [
                const Color(0xFF201239).withOpacity(.97),
                const Color(0xFF2D1A51).withOpacity(.82),
                const Color(0xFF211526).withOpacity(.48)
              ])))),
          Padding(
              padding: const EdgeInsets.all(24),
              child: ConstrainedBox(
                  constraints: const BoxConstraints(maxWidth: 430),
                  child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const Wrap(
                            spacing: 8,
                            crossAxisAlignment: WrapCrossAlignment.center,
                            children: [
                              Icon(Icons.hub_rounded,
                                  size: 18, color: Color(0xFF83EAD7)),
                              Text('UN ESPACE POUR COLLABORER',
                                  style: TextStyle(
                                      color: Color(0xFFD8CBFF),
                                      fontWeight: FontWeight.w700,
                                      fontSize: 12,
                                      letterSpacing: 1.2))
                            ]),
                        const SizedBox(height: 13),
                        const Text('Ensemble,\non va plus loin.',
                            style: TextStyle(
                                color: Colors.white,
                                fontSize: 31,
                                fontWeight: FontWeight.w800,
                                height: 1.08,
                                letterSpacing: -.8)),
                        const SizedBox(height: 20),
                        Row(children: [
                          SizedBox.square(
                              dimension: 74,
                              child: TweenAnimationBuilder<double>(
                                tween: Tween(begin: 0.0, end: progress),
                                duration:
                                    MediaQuery.disableAnimationsOf(context)
                                        ? Duration.zero
                                        : const Duration(milliseconds: 600),
                                curve: Curves.easeOutCubic,
                                builder: (context, value, _) =>
                                    Stack(fit: StackFit.expand, children: [
                                  CircularProgressIndicator(
                                      value: value,
                                      strokeCap: StrokeCap.round,
                                      strokeWidth: 6,
                                      color: const Color(0xFF83EAD7),
                                      backgroundColor: Colors.white24),
                                  Center(
                                      child: Text('${(value * 100).round()} %',
                                          style: const TextStyle(
                                              color: Colors.white,
                                              fontSize: 16,
                                              fontWeight: FontWeight.bold))),
                                ]),
                              )),
                          const SizedBox(width: 20),
                          Expanded(
                              child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                Text('$completed sur $total',
                                    style: const TextStyle(
                                        color: Colors.white,
                                        fontSize: 20,
                                        fontWeight: FontWeight.bold)),
                                const Text('Contributions terminées',
                                    style: TextStyle(color: Colors.white70)),
                              ])),
                        ]),
                      ]))),
        ]));
  }
}
