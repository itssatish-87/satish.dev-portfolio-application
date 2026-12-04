import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:url_launcher/url_launcher.dart';

class SocialLinks extends StatelessWidget {
  const SocialLinks({super.key});

  static const Color navy = Color(0xFF173B60);

  Future<void> _openLink(BuildContext context, String url) async {
    final uri = Uri.parse(url);

    try {
      final launched = await launchUrl(
        uri,
        mode: LaunchMode.platformDefault,
      );

      if (!launched && context.mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text('Link open nahi ho paaya'),
          ),
        );
      }
    } catch (e) {
      debugPrint('Could not launch $url: $e');

      if (context.mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text('Link open karte waqt error aaya'),
          ),
        );
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    final items = [
      {
        'icon': Icons.phone_outlined,
        'url': 'tel:8709313835',
        'label': 'Phone',
      },
      {
        'icon': Icons.alternate_email,
        'url': 'mailto:satishkumarssm2002@gmail.com',
        'label': 'Email',
      },
      {
        'icon': Icons.code,
        'url': 'https://github.com/itssatish-87',
        'label': 'GitHub',
      },
      {
        'icon': Icons.work_outline,
        'url': 'https://www.linkedin.com/in/satish-kumar-01a9a82ba/',
        'label': 'LinkedIn',
      },

    ];

    return Row(
      children: items.map((item) {
        return Expanded(
          child: Container(
            height: 45.h,
            margin: EdgeInsets.symmetric(horizontal: 8.w),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(16.r),
              border: Border.all(
                color: const Color(0xFFE5EFF8),
              ),
              boxShadow: [
                BoxShadow(
                  color: const Color(0xFF102544)
                      .withValues(alpha: 0.035),
                  blurRadius: 10,
                  offset: const Offset(0, 4),
                ),
              ],
            ),
            child: Material(
              color: Colors.transparent,
              borderRadius: BorderRadius.circular(16.r),
              child: InkWell(
                borderRadius: BorderRadius.circular(16.r),
                onTap: () => _openLink(
                  context,
                  item['url'] as String,
                ),
                child: Center(
                  child: Icon(
                    item['icon'] as IconData,
                    color: navy,
                    size: 16.sp,
                  ),
                ),
              ),
            ),
          ),
        );
      }).toList(),
    );
  }
}