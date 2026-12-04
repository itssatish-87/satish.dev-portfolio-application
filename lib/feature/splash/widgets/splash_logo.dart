import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../core/constant/app_colors.dart';


class SplashLogo extends StatelessWidget {
  const SplashLogo({
    super.key,
    required this.animation,
  });

  final Animation<double> animation;

  @override
  Widget build(BuildContext context) {
    final slide = Tween<Offset>(
      begin: const Offset(0, -1.8),
      end: Offset.zero,
    ).animate(animation);

    return SlideTransition(
      position: slide,
      child: FadeTransition(
        opacity: animation,
        child: ScaleTransition(
          scale: Tween<double>(
            begin: 0.72,
            end: 1,
          ).animate(animation),
          child: Container(
            width: 100.w,
            height: 100.w,
            decoration: BoxDecoration(
              color: AppColors.white,
              borderRadius: BorderRadius.circular(34.r),
              boxShadow: [
                BoxShadow(
                  color: AppColors.primary.withValues(alpha: 0.20),
                  blurRadius: 32.r,
                  spreadRadius: 2.r,
                ),
              ],
            ),
            alignment: Alignment.center,
            child: ShaderMask(
              shaderCallback: (bounds) {
                return const LinearGradient(
                  colors: [
                    Color(0xFF00C9B7),
                    AppColors.primary,
                    AppColors.secondary,
                  ],
                ).createShader(bounds);
              },
              child: Text(
                '</>',
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 51.sp,
                  fontWeight: FontWeight.w900,
                  letterSpacing: -5,
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
