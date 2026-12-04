
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class StatsSection extends StatelessWidget {
  const StatsSection({super.key});

  @override
  Widget build(BuildContext context) {
    final stats = [
      ('3+', 'Projects'),
      ('5+', 'Technologies'),
      ('2027', 'Graduation'),
    ];

    return Row(
      children: stats.map((stat) {
        return Expanded(
          child: Container(
            margin: EdgeInsets.symmetric(horizontal: 6.w),
            padding: EdgeInsets.symmetric(vertical: 10.h),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(17.r),
              border: Border.all(
                color: const Color(0xFFE8F0F8),
              ),
            ),
            child: Column(
              children: [
                Text(
                  stat.$1,
                  style: TextStyle(
                    fontSize: 15.sp,
                    fontWeight: FontWeight.w800,
                    color: const Color(0xFF00AFA5),
                  ),
                ),
                SizedBox(height: 5.h),
                Text(
                  stat.$2,
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    fontSize: 10.sp,
                    color: const Color(0xFF526784),
                  ),
                ),
              ],
            ),
          ),
        );
      }).toList(),
    );
  }
}
