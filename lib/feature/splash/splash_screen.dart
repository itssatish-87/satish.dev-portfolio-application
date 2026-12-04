import 'dart:async';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../../core/constant/app_colors.dart';
import '../home/home_screen.dart';
import 'splash_controller.dart';
import 'widgets/splash_background.dart';
import 'widgets/splash_logo.dart';
import 'widgets/splash_title.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen>
    with SingleTickerProviderStateMixin {
  late final SplashController controller;
  Timer? navigationTimer;

  @override
  void initState() {
    super.initState();

    controller = SplashController(vsync: this);
    controller.start();

    navigationTimer = Timer(
      const Duration(milliseconds: 3800),
          () {
        if (!mounted) return;

        Navigator.of(context).pushReplacement(
          PageRouteBuilder(
            transitionDuration:
            const Duration(milliseconds: 600),
            pageBuilder: (_, animation, __) =>
            const HomeScreen(),
            transitionsBuilder: (_, animation, __, child) {
              return FadeTransition(
                opacity: animation,
                child: child,
              );
            },
          ),
        );
      },
    );
  }

  @override
  void dispose() {
    navigationTimer?.cancel();
    controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        children: [
          Positioned.fill(
            child: SplashBackground(
              animation: controller.glow,
            ),
          ),
          Center(
            child: Padding(
              padding: EdgeInsets.symmetric(horizontal: 20.w),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                mainAxisSize: MainAxisSize.min,
                children: [
                  SplashLogo(
                    animation: controller.logo,
                  ),
                  SizedBox(height: 28.h),
                  SplashTitle(
                    titleAnimation: controller.title,
                    subtitleAnimation: controller.subtitle,
                  ),
                ],
              ),
            ),
          ),
          Positioned(
            bottom: 32.h,
            left: 0,
            right: 0,
            child: Center(
              child: Text(
                'BUILDING IDEAS INTO APPS',
                style: TextStyle(
                  fontSize: 9.sp,
                  fontWeight: FontWeight.w600,
                  letterSpacing: 2,
                  color: AppColors.textSecondary,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
