import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:share_plus/share_plus.dart';
import 'package:url_launcher/url_launcher.dart';

class AboutScreen extends StatelessWidget {
  const AboutScreen({super.key});

  static const Color primaryColor = Color(0xFF0F766E);
  static const Color backgroundColor = Color(0xFFF7F9FC);
  static const Color textColor = Color(0xFF172B4D);
  static const Color secondaryTextColor = Color(0xFF667085);

  static const String resumePath =
      'assets/images/Satish_kumar_Resume.pdf';

  @override
  Widget build(BuildContext context) {
    return Container(
      color: backgroundColor,
      child: SingleChildScrollView(
        padding: EdgeInsets.fromLTRB(20.w, 20.h, 20.w, 28.h),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _buildHeader(),
            SizedBox(height: 20.h),
            _buildAboutCard(),
            SizedBox(height: 20.h),
            _buildSectionTitle('Education'),
            SizedBox(height: 12.h),
            _buildEducationCard(),
            SizedBox(height: 20.h),
            _buildSectionTitle('Experience'),
            SizedBox(height: 12.h),
            _buildExperienceCard(),
            SizedBox(height: 20.h),
            _buildSectionTitle('Career Focus'),
            SizedBox(height: 12.h),
            _buildCareerFocusCard(),
            SizedBox(height: 20.h),
            _buildSectionTitle('Technical Skills'),
            SizedBox(height: 12.h),
            _buildSkillsCard(),
            SizedBox(height: 20.h),
            _buildSectionTitle('What I Build'),
            SizedBox(height: 12.h),
            _buildWhatIBuildCard(),
            SizedBox(height: 20.h),
            _buildResumeButton(context),
          ],
        ),
      ),
    );
  }

  Widget _buildHeader() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'About Me',
          style: TextStyle(
            fontSize: 15.sp,
            fontWeight: FontWeight.w800,
            color: textColor,
          ),
        ),
        SizedBox(height: 6.h),
        Text(
          'My journey, experience and career goals',
          style: TextStyle(
            fontSize: 12.sp,
            color: secondaryTextColor,
          ),
        ),
      ],
    );
  }

  Widget _buildAboutCard() {
    return Container(
      width: double.infinity,
      padding: EdgeInsets.all(18.w),
      decoration: _cardDecoration(),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            width: 40.w,
            height: 40.w,
            decoration: BoxDecoration(
              color: primaryColor.withOpacity(0.10),
              borderRadius: BorderRadius.circular(14.r),
            ),
            child: Icon(
              Icons.person_outline_rounded,
              color: primaryColor,
              size: 18.sp,
            ),
          ),
          SizedBox(height: 8.h),
          Text(
            'Hello, I’m Satish',
            style: TextStyle(
              fontSize: 14.sp,
              fontWeight: FontWeight.w700,
              color: textColor,
            ),
          ),
          SizedBox(height: 8.h),
          Text(
            'I am a Computer Science student, Flutter Developer and '
                'Full Stack Developer who enjoys building clean, '
                'user-friendly mobile applications and practical software solutions. '
                'I work with Flutter and Dart, integrate REST APIs, and have '
                'experience with backend technologies.',
            style: TextStyle(
              fontSize: 11.sp,
              height: 1.4,
              color: secondaryTextColor,
            ),
          ),
          SizedBox(height: 8.h),
          Text(
            'I have completed a 3-month internship at Tech X IT Services '
                'and continue improving my skills through hands-on projects, '
                'learning and exploring new technologies.',
            style: TextStyle(
              fontSize: 11.sp,
              height: 1.4,
              color: secondaryTextColor,
            ),
          ),
          SizedBox(height: 12.h),
          Wrap(
            spacing: 8.w,
            runSpacing: 8.h,
            children: [
              _buildTag('Flutter Developer'),
              _buildTag('Full Stack Developer'),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildSectionTitle(String title) {
    return Text(
      title,
      style: TextStyle(
        fontSize: 14.sp,
        fontWeight: FontWeight.w700,
        color: textColor,
      ),
    );
  }

  Widget _buildEducationCard() {
    return Container(
      width: double.infinity,
      padding: EdgeInsets.all(16.w),
      decoration: _cardDecoration(),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            width: 40.w,
            height: 40.w,
            decoration: BoxDecoration(
              color: primaryColor.withOpacity(0.10),
              borderRadius: BorderRadius.circular(12.r),
            ),
            child: Icon(
              Icons.school_outlined,
              color: primaryColor,
              size: 18.sp,
            ),
          ),
          SizedBox(width: 12.w),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'B.Tech in Computer Science',
                  style: TextStyle(
                    fontSize: 12.sp,
                    fontWeight: FontWeight.w700,
                    color: textColor,
                  ),
                ),
                SizedBox(height: 6.h),
                Text(
                  'Teerthanker Mahaveer University',
                  style: TextStyle(
                    fontSize: 12.sp,
                    color: secondaryTextColor,
                  ),
                ),
                SizedBox(height: 8.h),
                Container(
                  padding: EdgeInsets.symmetric(
                    horizontal: 10.w,
                    vertical: 5.h,
                  ),
                  decoration: BoxDecoration(
                    color: const Color(0xFFEAF5F3),
                    borderRadius: BorderRadius.circular(20.r),
                  ),
                  child: Text(
                    '2023 – 2027',
                    style: TextStyle(
                      fontSize: 11.sp,
                      fontWeight: FontWeight.w600,
                      color: primaryColor,
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildExperienceCard() {
    return Container(
      width: double.infinity,
      padding: EdgeInsets.all(16.w),
      decoration: _cardDecoration(),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            width: 40.w,
            height: 40.w,
            decoration: BoxDecoration(
              color: primaryColor.withOpacity(0.10),
              borderRadius: BorderRadius.circular(12.r),
            ),
            child: Icon(
              Icons.work_outline_rounded,
              color: primaryColor,
              size: 18.sp,
            ),
          ),
          SizedBox(width: 12.w),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Flutter Development Intern',
                  style: TextStyle(
                    fontSize: 12.sp,
                    fontWeight: FontWeight.w700,
                    color: textColor,
                  ),
                ),
                SizedBox(height: 6.h),
                Text(
                  'Tech X IT Services',
                  style: TextStyle(
                    fontSize: 12.sp,
                    color: secondaryTextColor,
                  ),
                ),
                SizedBox(height: 8.h),
                Container(
                  padding: EdgeInsets.symmetric(
                    horizontal: 10.w,
                    vertical: 5.h,
                  ),
                  decoration: BoxDecoration(
                    color: const Color(0xFFEAF5F3),
                    borderRadius: BorderRadius.circular(20.r),
                  ),
                  child: Text(
                    'June – August 2026 · 3 Months',
                    style: TextStyle(
                      fontSize: 11.sp,
                      fontWeight: FontWeight.w600,
                      color: primaryColor,
                    ),
                  ),
                ),
                SizedBox(height: 10.h),
                Text(
                  'Worked on Flutter application development, '
                      'UI implementation, API integration and practical '
                      'software development tasks.',
                  style: TextStyle(
                    fontSize: 11.sp,
                    height: 1.4,
                    color: secondaryTextColor,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildCareerFocusCard() {
    return Container(
      width: double.infinity,
      padding: EdgeInsets.all(16.w),
      decoration: _cardDecoration(),
      child: Column(
        children: [
          _buildFocusItem(
            icon: Icons.phone_android_rounded,
            title: 'Flutter / Mobile App Development',
            subtitle: 'Building cross-platform applications with Flutter and Dart',
          ),
          SizedBox(height: 8.h),
          _buildFocusItem(
            icon: Icons.api_rounded,
            title: 'API Integration',
            subtitle: 'Connecting mobile apps with RESTful services',
          ),
          SizedBox(height: 8.h),
          _buildFocusItem(
            icon: Icons.storage_rounded,
            title: 'Full Stack Development',
            subtitle: 'Developing backend services and working with databases',
          ),
          SizedBox(height: 8.h),
          _buildFocusItem(
            icon: Icons.rocket_launch_outlined,
            title: 'Career Goal',
            subtitle: 'Seeking Flutter Developer and Mobile App Developer '
                'opportunities, including internships and full-time roles',
          ),
        ],
      ),
    );
  }

  Widget _buildFocusItem({
    required IconData icon,
    required String title,
    required String subtitle,
  }) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Icon(icon, color: primaryColor, size: 20.sp),
        SizedBox(width: 12.w),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                title,
                style: TextStyle(
                  fontSize: 12.sp,
                  fontWeight: FontWeight.w700,
                  color: textColor,
                ),
              ),
              SizedBox(height: 4.h),
              Text(
                subtitle,
                style: TextStyle(
                  fontSize: 11.sp,
                  height: 1.4,
                  color: secondaryTextColor,
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildSkillsCard() {
    final skills = [
      // First Priority: Flutter & Mobile Development
      'Flutter',
      'Dart',
      'Provider & Riverpod',
      'Responsive UI',
      'REST APIs',
      'Firebase',
      'Debugging',
      'App Deployment',
      'Git & GitHub',

      // Backend Skills (Full-Stack Edge)
      'Node.js',
      'Express.js',
      'MongoDB',
      'JWT Authentication',
      'JavaScript',
    ];

    return Container(
      width: double.infinity,
      padding: EdgeInsets.all(16.w),
      decoration: _cardDecoration(),
      child: Wrap(
        spacing: 8.w,
        runSpacing: 10.h,
        children: skills.map((skill) => _buildTag(skill)).toList(),
      ),
    );
  }

  Widget _buildWhatIBuildCard() {
    final items = [
      'Cross-platform mobile applications',
      'Responsive and user-friendly interfaces',
      'Apps integrated with REST APIs',
      'Firebase-powered app features',
      'Backend-connected applications',
    ];

    return Container(
      width: double.infinity,
      padding: EdgeInsets.all(16.w),
      decoration: _cardDecoration(),
      child: Column(
        children: items.map((item) {
          return Padding(
            padding: EdgeInsets.only(bottom: 12.h),
            child: Row(
              children: [
                Icon(
                  Icons.check_circle_rounded,
                  color: primaryColor,
                  size: 16.sp,
                ),
                SizedBox(width: 10.w),
                Expanded(
                  child: Text(
                    item,
                    style: TextStyle(
                      fontSize: 11.sp,
                      color: secondaryTextColor,
                    ),
                  ),
                ),
              ],
            ),
          );
        }).toList(),
      ),
    );
  }

  Widget _buildTag(String text) {
    return Container(
      padding: EdgeInsets.symmetric(
        horizontal: 10.w,
        vertical: 6.h,
      ),
      decoration: BoxDecoration(
        color: const Color(0xFFEAF5F3),
        borderRadius: BorderRadius.circular(20.r),
      ),
      child: Text(
        text,
        style: TextStyle(
          fontSize: 11.sp,
          fontWeight: FontWeight.w600,
          color: primaryColor,
        ),
      ),
    );
  }

  Widget _buildResumeButton(BuildContext context) {
    return SizedBox(
      width: double.infinity,
      child: ElevatedButton.icon(
        onPressed: () async {
          try {
            final byteData = await rootBundle.load(resumePath);

            final bytes = byteData.buffer.asUint8List(
              byteData.offsetInBytes,
              byteData.lengthInBytes,
            );

            final file = XFile.fromData(
              bytes,
              mimeType: 'application/pdf',
              name: 'Satish_Kumar_Resume.pdf',
            );

            await Share.shareXFiles(
              [file],
              subject: 'Satish Kumar Resume',
              text: 'My Resume',
            );
          } catch (e) {
            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(
                content: Text('Unable to share resume: $e'),
              ),
            );
          }
        },
        icon: Icon(Icons.download_rounded, size: 18.sp),
        label: Text(
          'Download Resume',
          style: TextStyle(
            fontSize: 12.sp,
            fontWeight: FontWeight.w700,
          ),
        ),
        style: ElevatedButton.styleFrom(
          backgroundColor: primaryColor,
          foregroundColor: Colors.white,
          padding: EdgeInsets.symmetric(vertical: 14.h),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(12.r),
          ),
          elevation: 0,
        ),
      ),
    );
  }

  BoxDecoration _cardDecoration() {
    return BoxDecoration(
      color: Colors.white,
      borderRadius: BorderRadius.circular(18.r),
      border: Border.all(
        color: const Color(0xFFE9EDF3),
      ),
      boxShadow: [
        BoxShadow(
          color: Colors.black.withOpacity(0.025),
          blurRadius: 12.r,
          offset: Offset(0, 4.h),
        ),
      ],
    );
  }
}