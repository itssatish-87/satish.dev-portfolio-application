import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter/services.dart';
import 'package:path_provider/path_provider.dart';
import 'package:share_plus/share_plus.dart';
import 'package:url_launcher/url_launcher.dart';

class HeroSection extends StatelessWidget {
  const HeroSection({super.key});

  static const Color navy = Color(0xFF102544);
  static const Color teal = Color(0xFF00AFA5);
  static const Color muted = Color(0xFF526784);

  Future<void> _hireMe(BuildContext context) async {
    final uri = Uri(
      scheme: 'mailto',
      path: 'satishkumarssm2002@gmail.com',
      queryParameters: {
        'subject': 'Hiring Inquiry - Flutter Developer',
        'body':
        'Hello Satish,\n\nI am contacting you regarding a Flutter Developer opportunity.',
      },
    );

    try {
      final launched = await launchUrl(
        uri,
        mode: LaunchMode.platformDefault,
      );

      if (!launched && context.mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text('Email app open nahi ho paaya.'),
          ),
        );
      }
    } catch (e) {
      debugPrint('Could not open email: $e');

      if (context.mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text('Email app open nahi ho paaya.'),
          ),
        );
      }
    }
  }

  Future<void> _downloadResume(BuildContext context) async {
    try {
      final data = await rootBundle.load(
        'assets/images/Satish_kumar_Resume.pdf',
      );

      final bytes = data.buffer.asUint8List();
      final tempDir = await getTemporaryDirectory();

      final file = File(
        '${tempDir.path}/Satish_Kumar_Resume.pdf',
      );

      await file.writeAsBytes(bytes, flush: true);

      await Share.shareXFiles(
        [XFile(file.path)],
        text: 'Satish Kumar - Resume',
      );
    } catch (e) {
      debugPrint('Resume sharing failed: $e');

      if (context.mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text('Resume share karne mein error aaya.'),
          ),
        );
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.all(18.w),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(24.r),
        border: Border.all(
          color: const Color(0xFFE5F0F7),
        ),
        boxShadow: [
          BoxShadow(
            color: navy.withValues(alpha: 0.045),
            blurRadius: 20,
            offset: const Offset(0, 7),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Container(
                      padding: EdgeInsets.symmetric(
                        horizontal: 2.w,
                        vertical: 3.h,
                      ),
                      decoration: BoxDecoration(
                        color: const Color(0xFFE5F8F5),
                        borderRadius: BorderRadius.circular(20.r),
                      ),
                      child: Text(
                        'AVAILABLE FOR OPPORTUNITIES',
                        style: TextStyle(
                          fontSize: 8.sp,
                          fontWeight: FontWeight.w800,
                          letterSpacing: 0.4,
                          color: const Color(0xFF00877F),
                        ),
                      ),
                    ),
                    SizedBox(height: 14.h),
                    Text(
                      'Hello, I am',
                      style: TextStyle(
                        fontSize: 11.sp,
                        color: muted,
                      ),
                    ),
                    SizedBox(height: 4.h),
                    Text(
                      'Satish Kumar',
                      style: TextStyle(
                        fontSize: 18.sp,
                        fontWeight: FontWeight.w800,
                        color: navy,
                      ),
                    ),
                    SizedBox(height: 5.h),
                    Text(
                      'Flutter Developer',
                      style: TextStyle(
                        fontSize: 12.sp,
                        fontWeight: FontWeight.w700,
                        color: teal,
                      ),
                    ),
                  ],
                ),
              ),
              SizedBox(width: 10.w),
              Container(
                width: 80.w,
                height: 80.w,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  gradient: const LinearGradient(
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                    colors: [
                      Color(0xFFC8F5EF),
                      Color(0xFFDDEAFF),
                    ],
                  ),
                  border: Border.all(
                    color: Colors.white,
                    width: 3.w,
                  ),
                ),
                child: ClipOval(
                  child: Image.asset(
                    'assets/images/satish.png',
                    width: 80.w,
                    height: 80.w,
                    fit: BoxFit.fill,
                    errorBuilder: (context, error, stackTrace) {
                      return Icon(
                        Icons.person_rounded,
                        size: 52.sp,
                        color: const Color(0xFF356A85),
                      );
                    },
                  ),
                ),
              ),
            ],
          ),
          SizedBox(height: 8.h),
          Text(
            'I build modern mobile applications with Flutter '
                'and connect them with reliable backend APIs.',
            style: TextStyle(
              fontSize: 11.sp,
              height: 1.6,
              color: muted,
            ),
          ),
          SizedBox(height: 8.h),
          Row(
            children: [
              Expanded(
                child: ElevatedButton.icon(
                  onPressed: () => _hireMe(context),
                  icon: Icon(
                    Icons.send_rounded,
                    size: 12.sp,
                  ),
                  label: Text(
                    'Hire Me',
                    style: TextStyle(
                      fontSize: 12.sp,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: teal,
                    foregroundColor: Colors.white,
                    elevation: 0,
                    minimumSize: Size(0, 35.h),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(13.r),
                    ),
                  ),
                ),
              ),
              SizedBox(width: 10.w),
              Expanded(
                child: OutlinedButton.icon(
                  onPressed: () => _downloadResume(context),
                  icon: Icon(
                    Icons.download_rounded,
                    size: 12.sp,
                  ),
                  label: Text(
                    'Download CV',
                    style: TextStyle(
                      fontSize: 11.sp,
                    ),
                  ),
                  style: OutlinedButton.styleFrom(
                    foregroundColor: navy,
                    minimumSize: Size(0, 35.h),
                    side: const BorderSide(
                      color: Color(0xFFB8DCD9),
                    ),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(13.r),
                    ),
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}