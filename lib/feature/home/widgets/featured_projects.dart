import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../project_details_screen.dart';

class FeaturedProjects extends StatelessWidget {
  const FeaturedProjects({
    super.key,
    required this.onViewAll,
  });

  final VoidCallback onViewAll;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(
              'Featured Projects',
              style: TextStyle(
                fontSize: 15.sp,
                fontWeight: FontWeight.w800,
                color: const Color(0xFF102544),
              ),
            ),
            TextButton(
              onPressed: onViewAll,
              child: Text(
                'View All',
                style: TextStyle(
                  fontSize: 11.sp,
                  fontWeight: FontWeight.w700,
                  color: const Color(0xFF008DCE),
                ),
              ),
            ),
          ],
        ),

        SizedBox(height: 8.h),

        _ProjectCard(
          title: 'WorkSphere',
          subtitle: 'Company Management System',
          description: 'Streamlines workflows, service requests, and project operations.',
          icon: Icons.business_center_outlined,
          colors: const [
            Color(0xFFD6E4FF),
            Color(0xFFEEF4FF),
          ],
          technologies: const [
            'Flutter',
            'Node.js',
            'Express.js',
            'MongoDB',
            'JWT',
            'Cloudinary',
          ],
        ),

        SizedBox(height: 12.h),

        _ProjectCard(
          title: 'Raj Kisan Kendra',
          subtitle: 'Agriculture Product Catalogue App',
          description: 'Helps farmers explore agri-products and farming guidance.',
          icon: Icons.agriculture_outlined,
          colors: const [
            Color(0xFFD8F3DC),
            Color(0xFFF0FAF2),
          ],
          technologies: const [
            'Flutter',
            'Dart',
            'Provider',
            'REST API',
            'Hindi & English',
          ],
        ),


        SizedBox(height: 12.h),

        _ProjectCard(
          title: 'GoCart',
          subtitle: 'AI Shopping App',
          description: 'Smart shopping with AI recommendations.',
          icon: Icons.shopping_cart_outlined,
          colors: const [
            Color(0xFFFFDDE5),
            Color(0xFFFFF0F3),
          ],
          technologies: const ['Flutter', 'Dart', 'Firebase'],
        ),




      ],
    );
  }
}

class _ProjectCard extends StatelessWidget {
  const _ProjectCard({
    required this.title,
    required this.subtitle,
    required this.description,
    required this.icon,
    required this.colors,
    required this.technologies,
  });

  final String title;
  final String subtitle;
  final String description;
  final IconData icon;
  final List<Color> colors;
  final List<String> technologies;

  void _openProjectDetails(BuildContext context) {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (_) => ProjectDetailsScreen(
          title: title,
          subtitle: subtitle,
          description: description,
          technologies: technologies,
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Material(
      color: Colors.transparent,
      child: InkWell(
        onTap: () => _openProjectDetails(context),
        borderRadius: BorderRadius.circular(20.r),
        child: Container(
          padding: EdgeInsets.all(12.w),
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
          child: Row(
            children: [
              Container(
                width: 50.w,
                height: 55.h,
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                    colors: colors,
                  ),
                  borderRadius: BorderRadius.circular(16.r),
                ),
                child: Icon(
                  icon,
                  size: 22.sp,
                  color: const Color(0xFF245D83),
                ),
              ),

              SizedBox(width: 13.w),

              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      title,
                      style: TextStyle(
                        fontSize: 12.sp,
                        fontWeight: FontWeight.w800,
                        color: const Color(0xFF102544),
                      ),
                    ),

                    SizedBox(height: 3.h),

                    Text(
                      subtitle,
                      style: TextStyle(
                        fontSize: 11.sp,
                        fontWeight: FontWeight.w600,
                        color: const Color(0xFF344B65),
                      ),
                    ),

                    SizedBox(height: 5.h),

                    Text(
                      description,
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                      style: TextStyle(
                        fontSize: 10.sp,
                        height: 1,
                        color: const Color(0xFF526784),
                      ),
                    ),
                  ],
                ),
              ),

              SizedBox(width: 6.w),

              Icon(
                Icons.chevron_right,
                color: const Color(0xFF008DCE),
                size: 20.sp,
              ),
            ],
          ),
        ),
      ),
    );
  }
}