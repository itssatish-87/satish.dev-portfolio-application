import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../core/constant/app_colors.dart';


class SplashTitle extends StatelessWidget {
  const SplashTitle({
    super.key,
    required this.titleAnimation,
    required this.subtitleAnimation,
  });

  final Animation<double> titleAnimation;
  final Animation<double> subtitleAnimation;

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        SlideTransition(
          position: Tween<Offset>(
            begin: const Offset(1.2, 0),
            end: Offset.zero,
          ).animate(titleAnimation),
          child: FadeTransition(
            opacity: titleAnimation,
            child: RichText(
              text: TextSpan(
                style: TextStyle(
                  fontSize: 34.sp,
                  fontWeight: FontWeight.w800,
                  letterSpacing: -1.2,
                ),
                children: const [
                  TextSpan(
                    text: 'Satish.',
                    style: TextStyle(color: AppColors.dark),
                  ),
                  TextSpan(
                    text: 'dev',
                    style: TextStyle(color: AppColors.primary),
                  ),
                ],
              ),
            ),
          ),
        ),
        SizedBox(height: 10.h),
        SlideTransition(
          position: Tween<Offset>(
            begin: const Offset(-1.2, 0),
            end: Offset.zero,
          ).animate(subtitleAnimation),
          child: FadeTransition(
            opacity: subtitleAnimation,
            child: Text(
              'FLUTTER DEVELOPER',
              textAlign: TextAlign.center,
              style: TextStyle(
                fontSize: 12.sp,
                fontWeight: FontWeight.w600,
                letterSpacing: 2.2,
                color: AppColors.textSecondary,
              ),
            ),
          ),
        ),
      ],
    );
  }
}
