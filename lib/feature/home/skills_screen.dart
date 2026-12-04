import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class SkillsScreen extends StatelessWidget {
  const SkillsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      padding: EdgeInsets.fromLTRB(16.w, 20.h, 16.w, 24.h),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'My Skills',
            style: TextStyle(
              fontSize: 15.sp,
              fontWeight: FontWeight.w800,
              color: const Color(0xFF102544),
            ),
          ),
          SizedBox(height: 6.h),
          Text(
            'Technologies and tools I use to build cross-platform Flutter applications.',
            style: TextStyle(
              fontSize: 11.sp,
              height: 1.4,
              color: const Color(0xFF64748B),
            ),
          ),

          SizedBox(height: 22.h),

          const _SkillCategoryCard(
            title: 'Flutter & UI Development',
            subtitle: 'Building responsive cross-platform mobile apps',
            icon: Icons.phone_android_rounded,
            skills: [
              'Flutter',
              'Dart',
              'Responsive UI',
              'Custom Widgets',
              'Animations',
              'Localization (Hindi/English)',
            ],
          ),

          SizedBox(height: 14.h),

          const _SkillCategoryCard(
            title: 'State Management & Architecture',
            subtitle: 'Writing scalable and maintainable Flutter code',
            icon: Icons.layers_outlined,
            skills: [
              'Provider',
              'Riverpod',
              'Clean Architecture',
              'MVC / MVVM',
              'Lazy Loading & Caching',
            ],
          ),

          SizedBox(height: 14.h),

          const _SkillCategoryCard(
            title: 'APIs & Backend Integration',
            subtitle: 'Connecting apps with secure server-side logic',
            icon: Icons.api_rounded,
            skills: [
              'REST API',
              'Dio / HTTP',
              'JSON Serialization',
              'Error Handling',
              'Node.js',
              'Express.js',
              'JWT Authentication',
              'Role-Based Access',
            ],
          ),

          SizedBox(height: 14.h),

          const _SkillCategoryCard(
            title: 'App Features & Integrations',
            subtitle: 'Third-party services and production features',
            icon: Icons.extension_outlined,
            skills: [
              'Push Notifications (FCM)',
              'Google Maps',
              'Payment Gateway',
            ],
          ),

          SizedBox(height: 14.h),

          const _SkillCategoryCard(
            title: 'Database, Cloud & Storage',
            subtitle: 'Managing remote and local application data',
            icon: Icons.cloud_outlined,
            skills: [
              'Firebase',
              'MongoDB',
              'Cloudinary',
              'Shared Preferences',
            ],
          ),

          SizedBox(height: 14.h),

          const _SkillCategoryCard(
            title: 'Performance & Debugging',
            subtitle: 'Optimizing, testing, and building release apps',
            icon: Icons.speed_rounded,
            skills: [
              'Flutter DevTools',
              'APK / App Bundle Build',
              'Live API Debugging',
            ],
          ),

          SizedBox(height: 14.h),

          const _SkillCategoryCard(
            title: 'Tools & Workflow',
            subtitle: 'Development, testing, and collaboration tools',
            icon: Icons.build_circle_outlined,
            skills: [
              'Git & GitHub',
              'Postman',
              'Android Studio',
              'VS Code',
              'Figma to Flutter',
            ],
          ),

          SizedBox(height: 22.h),

          const _TechStackSection(),
        ],
      ),
    );
  }
}

class _SkillCategoryCard extends StatelessWidget {
  const _SkillCategoryCard({
    required this.title,
    required this.subtitle,
    required this.icon,
    required this.skills,
  });

  final String title;
  final String subtitle;
  final IconData icon;
  final List<String> skills;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: EdgeInsets.all(16.w),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20.r),
        border: Border.all(
          color: const Color(0xFFE7F0F8),
        ),
        boxShadow: [
          BoxShadow(
            color: const Color(0xFF102544).withValues(alpha: 0.035),
            blurRadius: 12,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Container(
                width: 44.w,
                height: 44.w,
                decoration: BoxDecoration(
                  color: const Color(0xFFEAF6FC),
                  borderRadius: BorderRadius.circular(13.r),
                ),
                child: Icon(
                  icon,
                  size: 23.sp,
                  color: const Color(0xFF008DCE),
                ),
              ),
              SizedBox(width: 12.w),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      title,
                      style: TextStyle(
                        fontSize: 14.sp,
                        fontWeight: FontWeight.w800,
                        color: const Color(0xFF102544),
                      ),
                    ),
                    SizedBox(height: 3.h),
                    Text(
                      subtitle,
                      style: TextStyle(
                        fontSize: 10.sp,
                        color: const Color(0xFF64748B),
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),

          SizedBox(height: 16.h),

          Wrap(
            spacing: 8.w,
            runSpacing: 8.h,
            children: skills.map((skill) {
              return _SkillChip(label: skill);
            }).toList(),
          ),
        ],
      ),
    );
  }
}

class _SkillChip extends StatelessWidget {
  const _SkillChip({
    required this.label,
  });

  final String label;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.symmetric(
        horizontal: 11.w,
        vertical: 8.h,
      ),
      decoration: BoxDecoration(
        color: const Color(0xFFF0F7FC),
        borderRadius: BorderRadius.circular(9.r),
        border: Border.all(
          color: const Color(0xFFDCECF6),
        ),
      ),
      child: Text(
        label,
        style: TextStyle(
          fontSize: 11.sp,
          fontWeight: FontWeight.w600,
          color: const Color(0xFF245D83),
        ),
      ),
    );
  }
}

class _TechStackSection extends StatelessWidget {
  const _TechStackSection();

  @override
  Widget build(BuildContext context) {
    const technologies = [
      'Flutter',
      'Dart',
      'Provider',
      'Riverpod',
      'Firebase',
      'FCM',
      'Google Maps',
      'REST API',
      'Dio / HTTP',
      'Node.js',
      'Express.js',
      'MongoDB',
      'JWT',
      'Cloudinary',
      'Git',
      'GitHub',
      'Postman',
    ];

    return Container(
      width: double.infinity,
      padding: EdgeInsets.all(16.w),
      decoration: BoxDecoration(
        color: const Color(0xFF102544),
        borderRadius: BorderRadius.circular(20.r),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'Tech Stack',
            style: TextStyle(
              fontSize: 12.sp,
              fontWeight: FontWeight.w800,
              color: Colors.white,
            ),
          ),
          SizedBox(height: 2.h),
          Text(
            'Technologies I have worked with',
            style: TextStyle(
              fontSize: 10.sp,
              color: const Color(0xFFCBD5E1),
            ),
          ),
          SizedBox(height: 12.h),

          Wrap(
            spacing: 8.w,
            runSpacing: 8.h,
            children: technologies.map((technology) {
              return Container(
                padding: EdgeInsets.symmetric(
                  horizontal: 11.w,
                  vertical: 8.h,
                ),
                decoration: BoxDecoration(
                  color: Colors.white.withValues(alpha: 0.10),
                  borderRadius: BorderRadius.circular(9.r),
                  border: Border.all(
                    color: Colors.white.withValues(alpha: 0.12),
                  ),
                ),
                child: Text(
                  technology,
                  style: TextStyle(
                    fontSize: 9.sp,
                    fontWeight: FontWeight.w600,
                    color: Colors.white,
                  ),
                ),
              );
            }).toList(),
          ),
        ],
      ),
    );
  }
}