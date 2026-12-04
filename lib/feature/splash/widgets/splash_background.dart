import 'dart:math' as math;
import 'package:flutter/material.dart';

import '../../../core/constant/app_colors.dart';



class SplashBackground extends StatelessWidget {
  const SplashBackground({
    super.key,
    required this.animation,
  });

  final Animation<double> animation;

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: animation,
      builder: (context, child) {
        return CustomPaint(
          painter: _BackgroundPainter(animation.value),
          child: const SizedBox.expand(),
        );
      },
    );
  }
}

class _BackgroundPainter extends CustomPainter {
  _BackgroundPainter(this.progress);

  final double progress;

  @override
  void paint(Canvas canvas, Size size) {
    final rect = Offset.zero & size;

    canvas.drawRect(
      rect,
      Paint()
        ..shader = const LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [
            Color(0xFFFFFFFF),
            Color(0xFFF0FBFF),
            Color(0xFFF8FAFC),
          ],
        ).createShader(rect),
    );

    final wavePaint = Paint()
      ..style = PaintingStyle.fill;

    final wave1 = Path()
      ..moveTo(0, size.height * 0.08)
      ..cubicTo(
        size.width * 0.25,
        size.height * (0.02 + progress * 0.025),
        size.width * 0.40,
        size.height * 0.22,
        size.width,
        size.height * 0.08,
      )
      ..lineTo(size.width, 0)
      ..lineTo(0, 0)
      ..close();

    wavePaint.shader = const LinearGradient(
      colors: [
        Color(0x55B8F3FF),
        Color(0x223B82F6),
      ],
    ).createShader(rect);

    canvas.drawPath(wave1, wavePaint);

    final wave2 = Path()
      ..moveTo(0, size.height * 0.72)
      ..cubicTo(
        size.width * 0.30,
        size.height * (0.82 - progress * 0.025),
        size.width * 0.70,
        size.height * 0.62,
        size.width,
        size.height * 0.75,
      )
      ..lineTo(size.width, size.height)
      ..lineTo(0, size.height)
      ..close();

    wavePaint.shader = const LinearGradient(
      colors: [
        Color(0x227CE8F4),
        Color(0x443B82F6),
      ],
    ).createShader(rect);

    canvas.drawPath(wave2, wavePaint);

    final random = math.Random(42);
    final particlePaint = Paint()
      ..color = AppColors.primary.withValues(alpha: 0.42);

    for (int i = 0; i < 24; i++) {
      final x = random.nextDouble() * size.width;
      final baseY = random.nextDouble() * size.height;
      final y = (baseY +
          math.sin(progress * math.pi * 2 + i) * 12)
          .clamp(0.0, size.height);

      canvas.drawCircle(
        Offset(x, y),
        1.5 + random.nextDouble() * 2,
        particlePaint,
      );
    }
  }

  @override
  bool shouldRepaint(covariant _BackgroundPainter oldDelegate) {
    return oldDelegate.progress != progress;
  }
}
