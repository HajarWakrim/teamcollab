import 'premium_ui.dart' show bannerFrame;
import 'package:flutter/material.dart';

class TeamBanner extends StatelessWidget {
  const TeamBanner({super.key});
  @override
  Widget build(BuildContext context) => ClipRRect(
      borderRadius: BorderRadius.circular(24),
      child: SizedBox(
          height: 156,
          child: Stack(fit: StackFit.expand, children: [
            Image.asset('assets/images/teamwork.png',
                frameBuilder: bannerFrame,
                fit: BoxFit.cover,
                errorBuilder: (_, __, ___) =>
                    const ColoredBox(color: Color(0xFF36265C))),
            const DecoratedBox(
                decoration: BoxDecoration(
                    gradient: LinearGradient(
                        colors: [Color(0xEB211739), Color(0x33211739)]))),
            const Align(
                alignment: Alignment.centerLeft,
                child: Padding(
                    padding: EdgeInsets.all(22),
                    child: Text.rich(
                        TextSpan(children: [
                          TextSpan(text: 'Une vision.\nDes talents. '),
                          WidgetSpan(
                              child: Icon(Icons.rocket_launch_rounded,
                                  size: 24, color: Color(0xFF83EAD7)))
                        ]),
                        style: TextStyle(
                            color: Colors.white,
                            fontWeight: FontWeight.w800,
                            fontSize: 24,
                            height: 1.15)))),
          ])));
}
