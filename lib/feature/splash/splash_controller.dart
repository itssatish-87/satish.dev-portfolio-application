import 'package:flutter/animation.dart';

class SplashController {
  SplashController({required TickerProvider vsync}) {
    _controller = AnimationController(
      vsync: vsync,
      duration: const Duration(milliseconds: 3000),
    );

    logo = CurvedAnimation(
      parent: _controller,
      curve: const Interval(0.0, 0.45, curve: Curves.easeOutCubic),
    );

    title = CurvedAnimation(
      parent: _controller,
      curve: const Interval(0.30, 0.68, curve: Curves.easeOutCubic),
    );

    subtitle = CurvedAnimation(
      parent: _controller,
      curve: const Interval(0.48, 0.82, curve: Curves.easeOutCubic),
    );

    glow = CurvedAnimation(
      parent: _controller,
      curve: const Interval(0.70, 1.0, curve: Curves.easeInOut),
    );
  }

  late final AnimationController _controller;
  late final Animation<double> logo;
  late final Animation<double> title;
  late final Animation<double> subtitle;
  late final Animation<double> glow;

  void start() => _controller.forward();

  void dispose() => _controller.dispose();
}
