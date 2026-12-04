import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:url_launcher/url_launcher.dart';

class ProjectDetailsScreen extends StatelessWidget {
  const ProjectDetailsScreen({
    super.key,
    required this.title,
    required this.subtitle,
    required this.description,
    required this.technologies,
    this.screenshots = const [],
    this.features = const [],
    this.githubUrl = 'https://github.com/your-username/project-name',
    this.demoUrl = 'https://your-project-demo.com',
  });

  final String title;
  final String subtitle;
  final String description;
  final List<String> technologies;
  final List<String> screenshots;
  final List<String> features;
  final String? githubUrl;
  final String? demoUrl;

  static const Color primaryColor = Color(0xFF00AFA5);
  static const Color navyColor = Color(0xFF102544);
  static const Color mutedColor = Color(0xFF526784);
  static const Color backgroundColor = Color(0xFFF7FBFF);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: backgroundColor,
      appBar: AppBar(
        title: Text(
          title,
          style: TextStyle(
            fontSize: 15.sp,
            fontWeight: FontWeight.bold,
          ),
        ),
        backgroundColor: backgroundColor,
        foregroundColor: navyColor,
        elevation: 0,
      ),
      body: SingleChildScrollView(
        padding: EdgeInsets.all(20.w),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _buildScreenshotBanner(context),
            SizedBox(height: 24.h),

            Text(
              title,
              style: TextStyle(
                fontSize: 13.sp,
                fontWeight: FontWeight.w800,
                color: navyColor,
              ),
            ),
            SizedBox(height: 6.h),

            Text(
              subtitle,
              style: TextStyle(
                fontSize: 12.sp,
                color: primaryColor,
                fontWeight: FontWeight.w600,
              ),
            ),
            SizedBox(height: 20.h),

            // Pass context here to make links work
            _buildActionButtons(context),
            SizedBox(height: 24.h),

            _buildSectionTitle('About Project', 13.sp),
            SizedBox(height: 8.h),

            Text(
              description,
              style: TextStyle(
                fontSize: 11.sp,
                height: 1.6,
                color: mutedColor,
              ),
            ),
            SizedBox(height: 24.h),

            if (features.isNotEmpty) ...[
              _buildSectionTitle('Key Features', 13.sp),
              SizedBox(height: 12.h),
              _buildFeatures(),
              SizedBox(height: 24.h),
            ],

            _buildSectionTitle('Technologies Used', 12.sp),
            SizedBox(height: 12.h),
            _buildTechnologyChips(),
            SizedBox(height: 20.h),
          ],
        ),
      ),
    );
  }

  Widget _buildScreenshotBanner(BuildContext context) {
    if (screenshots.isEmpty) {
      return Container(
        width: double.infinity,
        height: 180.h,
        decoration: BoxDecoration(
          gradient: const LinearGradient(
            colors: [
              Color(0xFFDDF7F3),
              Color(0xFFE7F0FF),
            ],
          ),
          borderRadius: BorderRadius.circular(22.r),
        ),
        child: Icon(
          Icons.code_rounded,
          size: 50.sp,
          color: primaryColor,
        ),
      );
    }

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        SizedBox(
          height: 260.h,
          child: ListView.separated(
            scrollDirection: Axis.horizontal,
            itemCount: screenshots.length,
            separatorBuilder: (context, index) =>
                SizedBox(width: 12.w),
            itemBuilder: (context, index) {
              final imagePath = screenshots[index];

              return GestureDetector(
                onTap: () {
                  _openScreenshotPreview(
                    context,
                    index,
                  );
                },
                child: Container(
                  width: 180.w,
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(22.r),
                    border: Border.all(
                      color: const Color(0xFFE1EAF2),
                    ),
                    boxShadow: [
                      BoxShadow(
                        color: Colors.black.withOpacity(0.04),
                        blurRadius: 10.r,
                        offset: Offset(0, 4.h),
                      ),
                    ],
                  ),
                  clipBehavior: Clip.antiAlias,
                  child: Image.asset(
                    imagePath,
                    fit: BoxFit.cover,
                    errorBuilder: (context, error, stackTrace) {
                      return Container(
                        color: const Color(0xFFE7F0FF),
                        alignment: Alignment.center,
                        child: Icon(
                          Icons.image_not_supported_outlined,
                          size: 35.sp,
                          color: primaryColor,
                        ),
                      );
                    },
                  ),
                ),
              );
            },
          ),
        ),
        SizedBox(height: 8.h),
        Row(
          children: [
            Icon(
              Icons.swipe_rounded,
              size: 14.sp,
              color: mutedColor,
            ),
            SizedBox(width: 5.w),
            Text(
              'Swipe to view screenshots • Tap to preview',
              style: TextStyle(
                fontSize: 10.sp,
                color: mutedColor,
              ),
            ),
          ],
        ),
      ],
    );
  }

  void _openScreenshotPreview(
      BuildContext context,
      int initialIndex,
      ) {
    showDialog(
      context: context,
      barrierColor: Colors.black87,
      builder: (dialogContext) {
        return Dialog(
          backgroundColor: Colors.transparent,
          insetPadding: EdgeInsets.symmetric(horizontal: 12.w),
          child: SizedBox(
            height: 600.h,
            child: Stack(
              children: [
                PageView.builder(
                  controller: PageController(
                    initialPage: initialIndex,
                  ),
                  itemCount: screenshots.length,
                  itemBuilder: (context, index) {
                    return InteractiveViewer(
                      child: Center(
                        child: Image.asset(
                          screenshots[index],
                          fit: BoxFit.contain,
                          errorBuilder: (context, error, stackTrace) {
                            return Icon(
                              Icons.broken_image_outlined,
                              color: Colors.white,
                              size: 40.sp,
                            );
                          },
                        ),
                      ),
                    );
                  },
                ),
                Positioned(
                  top: 8.h,
                  right: 8.w,
                  child: IconButton(
                    onPressed: () {
                      Navigator.pop(dialogContext);
                    },
                    icon: Icon(
                      Icons.close_rounded,
                      color: Colors.white,
                      size: 26.sp,
                    ),
                  ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }

  // Updated: context is passed from build()
  Widget _buildActionButtons(BuildContext context) {
    final hasGithub =
        githubUrl != null && githubUrl!.trim().isNotEmpty;

    final hasDemo =
        demoUrl != null && demoUrl!.trim().isNotEmpty;

    if (!hasGithub && !hasDemo) {
      return const SizedBox.shrink();
    }

    return Row(
      children: [
        if (hasGithub)
          Expanded(
            child: _buildActionButton(
              label: 'GitHub',
              icon: Icons.code_rounded,
              isPrimary: true,
              onTap: () {
                _openLink(context, githubUrl!);
              },
            ),
          ),
        if (hasGithub && hasDemo)
          SizedBox(width: 12.w),
        if (hasDemo)
          Expanded(
            child: _buildActionButton(
              label: 'Live Demo',
              icon: Icons.open_in_new_rounded,
              isPrimary: false,
              onTap: () {
                _openLink(context, demoUrl!);
              },
            ),
          ),
      ],
    );
  }

  Widget _buildActionButton({
    required String label,
    required IconData icon,
    required bool isPrimary,
    required VoidCallback onTap,
  }) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(14.r),
      child: Container(
        height: 44.h,
        decoration: BoxDecoration(
          color: isPrimary ? primaryColor : Colors.white,
          borderRadius: BorderRadius.circular(14.r),
          border: Border.all(
            color: isPrimary
                ? primaryColor
                : const Color(0xFFDCE6EF),
          ),
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(
              icon,
              size: 17.sp,
              color: isPrimary ? Colors.white : navyColor,
            ),
            SizedBox(width: 7.w),
            Text(
              label,
              style: TextStyle(
                fontSize: 11.sp,
                fontWeight: FontWeight.w700,
                color: isPrimary ? Colors.white : navyColor,
              ),
            ),
          ],
        ),
      ),
    );
  }

  // Opens GitHub or Demo URL in an external app/browser
  Future<void> _openLink(
      BuildContext context,
      String url,
      ) async {
    final uri = Uri.tryParse(url);

    if (uri == null ||
        (uri.scheme != 'https' && uri.scheme != 'http')) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Invalid link'),
        ),
      );
      return;
    }

    try {
      final launched = await launchUrl(
        uri,
        mode: LaunchMode.externalApplication,
      );

      if (!launched && context.mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text('Unable to open link'),
          ),
        );
      }
    } catch (_) {
      if (context.mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text('Unable to open link'),
          ),
        );
      }
    }
  }

  Widget _buildSectionTitle(String title, double fontSize) {
    return Text(
      title,
      style: TextStyle(
        fontSize: fontSize,
        fontWeight: FontWeight.w700,
        color: navyColor,
      ),
    );
  }

  Widget _buildFeatures() {
    return Container(
      width: double.infinity,
      padding: EdgeInsets.all(16.w),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(18.r),
        border: Border.all(
          color: const Color(0xFFE1EAF2),
        ),
      ),
      child: Column(
        children: features.map((feature) {
          return Padding(
            padding: EdgeInsets.only(bottom: 12.h),
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Icon(
                  Icons.check_circle_rounded,
                  size: 17.sp,
                  color: primaryColor,
                ),
                SizedBox(width: 9.w),
                Expanded(
                  child: Text(
                    feature,
                    style: TextStyle(
                      fontSize: 11.sp,
                      height: 1.5,
                      color: mutedColor,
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

  Widget _buildTechnologyChips() {
    return Wrap(
      spacing: 8.w,
      runSpacing: 8.h,
      children: technologies.map((tech) {
        return Container(
          padding: EdgeInsets.symmetric(
            horizontal: 12.w,
            vertical: 8.h,
          ),
          decoration: BoxDecoration(
            color: const Color(0xFFE5F8F5),
            borderRadius: BorderRadius.circular(20.r),
          ),
          child: Text(
            tech,
            style: TextStyle(
              fontSize: 11.sp,
              color: const Color(0xFF00877F),
              fontWeight: FontWeight.w600,
            ),
          ),
        );
      }).toList(),
    );
  }
}