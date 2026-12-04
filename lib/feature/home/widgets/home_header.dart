
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class HomeHeader extends StatelessWidget {
  const HomeHeader({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        RichText(
          text: TextSpan(
            style: TextStyle(
              fontSize: 20.sp,
              fontWeight: FontWeight.w800,
              letterSpacing: -0.8,
            ),
            children: const [
              TextSpan(
                text: 'Satish',
                style: TextStyle(color: Color(0xFF102544)),
              ),
              TextSpan(
                text: '.dev',
                style: TextStyle(color: Color(0xFF00AFA5)),
              ),
            ],
          ),
        ),
        SizedBox(height: 4.h),
        Text(
          'Flutter Developer Portfolio',
          style: TextStyle(
            fontSize: 12.sp,
            color: const Color(0xFF526784),
          ),
        ),
      ],
    );
  }
}
