import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:url_launcher/url_launcher.dart';

class ContactScreen extends StatelessWidget {
  const ContactScreen({super.key});

  static const Color primaryColor = Color(0xFF0F766E);
  static const Color backgroundColor = Color(0xFFF7F9FC);
  static const Color textColor = Color(0xFF172B4D);
  static const Color secondaryTextColor = Color(0xFF667085);

  static const String email = 'satishkumarssm2002@gmail.com';
  static const String phone = '8709313835';
  static const String linkedIn =
      'https://www.linkedin.com/in/satish-kumar-01a9a82ba/';
  static const String github = 'https://github.com/itssatish-87';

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
            _buildIntroCard(),
            SizedBox(height: 20.h),
            _buildSectionTitle('Get in Touch'),
            SizedBox(height: 12.h),
            _buildContactCard(
              icon: Icons.email_outlined,
              title: 'Email',
              subtitle: email,
              onTap: () => _openLink(
                context,
                Uri(scheme: 'mailto', path: email),
              ),
            ),
            SizedBox(height: 12.h),
            _buildContactCard(
              icon: Icons.phone_outlined,
              title: 'Phone',
              subtitle: phone,
              onTap: () => _openLink(
                context,
                Uri(scheme: 'tel', path: phone),
              ),
            ),
            SizedBox(height: 20.h),
            _buildSectionTitle('Connect With Me'),
            SizedBox(height: 12.h),
            _buildContactCard(
              icon: Icons.work_outline_rounded,
              title: 'LinkedIn',
              subtitle: 'View my professional profile',
              onTap: () => _openLink(context, Uri.parse(linkedIn)),
            ),
            SizedBox(height: 12.h),
            _buildContactCard(
              icon: Icons.code_rounded,
              title: 'GitHub',
              subtitle: 'Explore my projects and repositories',
              onTap: () => _openLink(context, Uri.parse(github)),
            ),
            SizedBox(height: 20.h),
            _buildMessageCard(),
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
          'Contact',
          style: TextStyle(
            fontSize: 15.sp,
            fontWeight: FontWeight.w800,
            color: textColor,
          ),
        ),
        SizedBox(height: 6.h),
        Text(
          'Let’s connect and build something great',
          style: TextStyle(
            fontSize: 12.sp,
            color: secondaryTextColor,
          ),
        ),
      ],
    );
  }

  Widget _buildIntroCard() {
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
              Icons.waving_hand_rounded,
              color: primaryColor,
              size: 18.sp,
            ),
          ),
          SizedBox(height: 10.h),
          Text(
            'Have a project or opportunity?',
            style: TextStyle(
              fontSize: 14.sp,
              fontWeight: FontWeight.w700,
              color: textColor,
            ),
          ),
          SizedBox(height: 8.h),
          Text(
            'Feel free to reach out for job opportunities, '
                'collaborations or discussions about mobile app development.',
            style: TextStyle(
              fontSize: 11.sp,
              height: 1.4,
              color: secondaryTextColor,
            ),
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

  Widget _buildContactCard({
    required IconData icon,
    required String title,
    required String subtitle,
    required VoidCallback onTap,
  }) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(18.r),
      child: Container(
        width: double.infinity,
        padding: EdgeInsets.all(16.w),
        decoration: _cardDecoration(),
        child: Row(
          children: [
            Container(
              width: 40.w,
              height: 40.w,
              decoration: BoxDecoration(
                color: primaryColor.withOpacity(0.10),
                borderRadius: BorderRadius.circular(12.r),
              ),
              child: Icon(
                icon,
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
                      color: secondaryTextColor,
                    ),
                  ),
                ],
              ),
            ),
            Icon(
              Icons.open_in_new_rounded,
              size: 16.sp,
              color: secondaryTextColor,
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildMessageCard() {
    return Container(
      width: double.infinity,
      padding: EdgeInsets.all(16.w),
      decoration: BoxDecoration(
        color: const Color(0xFFEAF5F3),
        borderRadius: BorderRadius.circular(18.r),
      ),
      child: Row(
        children: [
          Icon(
            Icons.chat_bubble_outline_rounded,
            color: primaryColor,
            size: 20.sp,
          ),
          SizedBox(width: 10.w),
          Expanded(
            child: Text(
              'Open to new opportunities and collaborations.',
              style: TextStyle(
                fontSize: 11.sp,
                fontWeight: FontWeight.w600,
                color: primaryColor,
              ),
            ),
          ),
        ],
      ),
    );
  }

  Future<void> _openLink(BuildContext context, Uri uri) async {
    try {
      final opened = await launchUrl(
        uri,
        mode: LaunchMode.externalApplication,
      );

      if (!opened && context.mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text('Unable to open this link.'),
          ),
        );
      }
    } catch (e) {
      if (context.mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text('Something went wrong while opening the link.'),
          ),
        );
      }
    }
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