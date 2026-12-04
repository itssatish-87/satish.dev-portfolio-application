import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../../data/projects_data.dart';
import '../../model/portfolio_project.dart';
import 'project_details_screen.dart';

class ProjectsScreen extends StatefulWidget {
  const ProjectsScreen({super.key});

  @override
  State<ProjectsScreen> createState() => _ProjectsScreenState();
}

class _ProjectsScreenState extends State<ProjectsScreen> {
  final TextEditingController _searchController = TextEditingController();

  List<PortfolioProject> get _filteredProjects {
    final query = _searchController.text.trim().toLowerCase();

    if (query.isEmpty) {
      return portfolioProjects;
    }

    return portfolioProjects.where((project) {
      return project.title.toLowerCase().contains(query) ||
          project.subtitle.toLowerCase().contains(query) ||
          project.technologies.any(
                (technology) => technology.toLowerCase().contains(query),
          );
    }).toList();
  }

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  void _openProject(PortfolioProject project) {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (_) => ProjectDetailsScreen(
          title: project.title,
          subtitle: project.subtitle,
          description: project.description,
          technologies: project.technologies,
          screenshots: project.screenshots,
          features: project.features,
          githubUrl: project.githubUrl,
          demoUrl: project.demoUrl,
        ),
      ),
    );
  }

  IconData _getProjectIcon(String title) {
    switch (title.toLowerCase()) {
      case 'gocart':
        return Icons.shopping_cart_outlined;
      case 'solar master':
        return Icons.solar_power;
      case 'weather app':
        return Icons.cloud_outlined;
      default:
        return Icons.code_rounded;
    }
  }

  List<Color> _getProjectGradient(String title) {
    switch (title.toLowerCase()) {
      case 'gocart':
        return const [
          Color(0xFFFFDDE5),
          Color(0xFFFFF0F3),
        ];
      case 'solar master':
        return const [
          Color(0xFFFFE9B8),
          Color(0xFFFFF6DE),
        ];
      case 'weather app':
        return const [
          Color(0xFFDCEAFF),
          Color(0xFFEAF7FF),
        ];
      default:
        return const [
          Color(0xFFDDF7F3),
          Color(0xFFE7F0FF),
        ];
    }
  }

  @override
  Widget build(BuildContext context) {
    final projects = _filteredProjects;

    return SingleChildScrollView(
      padding: EdgeInsets.fromLTRB(16.w, 14.h, 16.w, 24.h),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'My Projects',
            style: TextStyle(
              fontSize: 15.sp,
              fontWeight: FontWeight.w800,
              color: const Color(0xFF102544),
            ),
          ),
          SizedBox(height: 6.h),
          Text(
            'A collection of apps and projects I have built.',
            style: TextStyle(
              fontSize: 11.sp,
              color: const Color(0xFF64748B),
              height: 1.5,
            ),
          ),

          SizedBox(height: 22.h),

          // Search bar
          Container(
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(15.r),
              border: Border.all(
                color: const Color(0xFFE3EDF5),
              ),
            ),
            child: TextField(
              controller: _searchController,
              onChanged: (_) => setState(() {}),
              style: TextStyle(
                fontSize: 13.sp,
                color: const Color(0xFF102544),
              ),
              decoration: InputDecoration(
                hintText: 'Search projects or technologies...',
                hintStyle: TextStyle(
                  fontSize: 12.sp,
                  color: const Color(0xFF94A3B8),
                ),
                prefixIcon: Icon(
                  Icons.search,
                  size: 20.sp,
                  color: const Color(0xFF64748B),
                ),
                suffixIcon: _searchController.text.isNotEmpty
                    ? IconButton(
                  onPressed: () {
                    _searchController.clear();
                    setState(() {});
                  },
                  icon: const Icon(Icons.close),
                )
                    : null,
                border: InputBorder.none,
                contentPadding: EdgeInsets.symmetric(vertical: 12.h),
              ),
            ),
          ),

          SizedBox(height: 20.h),

          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                'All Projects',
                style: TextStyle(
                  fontSize: 12.sp,
                  fontWeight: FontWeight.w800,
                  color: const Color(0xFF102544),
                ),
              ),
              Text(
                '${projects.length} Projects',
                style: TextStyle(
                  fontSize: 10.sp,
                  fontWeight: FontWeight.w600,
                  color: const Color(0xFF008DCE),
                ),
              ),
            ],
          ),

          SizedBox(height: 12.h),

          if (projects.isEmpty)
            _buildEmptyState()
          else
            ...projects.map(
                  (project) => Padding(
                padding: EdgeInsets.only(bottom: 14.h),
                child: _ProjectCard(
                  project: project,
                  icon: _getProjectIcon(project.title),
                  gradientColors: _getProjectGradient(project.title),
                  onTap: () => _openProject(project),
                ),
              ),
            ),
        ],
      ),
    );
  }

  Widget _buildEmptyState() {
    return Container(
      width: double.infinity,
      padding: EdgeInsets.symmetric(vertical: 30.h),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(18.r),
        border: Border.all(
          color: const Color(0xFFE7F0F8),
        ),
      ),
      child: Column(
        children: [
          Icon(
            Icons.search_off,
            size: 22.sp,
            color: const Color(0xFF94A3B8),
          ),
          SizedBox(height: 10.h),
          Text(
            'No projects found',
            style: TextStyle(
              fontSize: 14.sp,
              fontWeight: FontWeight.w700,
              color: const Color(0xFF102544),
            ),
          ),
          SizedBox(height: 4.h),
          Text(
            'Try searching with another keyword.',
            style: TextStyle(
              fontSize: 11.sp,
              color: const Color(0xFF64748B),
            ),
          ),
        ],
      ),
    );
  }
}

class _ProjectCard extends StatelessWidget {
  const _ProjectCard({
    required this.project,
    required this.icon,
    required this.gradientColors,
    required this.onTap,
  });

  final PortfolioProject project;
  final IconData icon;
  final List<Color> gradientColors;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return Material(
      color: Colors.white,
      borderRadius: BorderRadius.circular(20.r),
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(20.r),
        child: Container(
          padding: EdgeInsets.all(14.w),
          decoration: BoxDecoration(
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
                    width: 50.w,
                    height: 50.w,
                    decoration: BoxDecoration(
                      gradient: LinearGradient(
                        begin: Alignment.topLeft,
                        end: Alignment.bottomRight,
                        colors: gradientColors,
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
                          project.title,
                          style: TextStyle(
                            fontSize: 13.sp,
                            fontWeight: FontWeight.w800,
                            color: const Color(0xFF102544),
                          ),
                        ),
                        SizedBox(height: 4.h),
                        Text(
                          project.subtitle,
                          style: TextStyle(
                            fontSize: 11.sp,
                            fontWeight: FontWeight.w600,
                            color: const Color(0xFF64748B),
                          ),
                        ),
                      ],
                    ),
                  ),

                  Icon(
                    Icons.arrow_forward_rounded,
                    size: 18.sp,
                    color: const Color(0xFF008DCE),
                  ),
                ],
              ),

              SizedBox(height: 5.h),

              Wrap(
                spacing: 7.w,
                runSpacing: 7.h,
                children: project.technologies.map((technology) {
                  return Container(
                    padding: EdgeInsets.symmetric(
                      horizontal: 10.w,
                      vertical: 6.h,
                    ),
                    decoration: BoxDecoration(
                      color: const Color(0xFFF0F7FC),
                      borderRadius: BorderRadius.circular(8.r),
                    ),
                    child: Text(
                      technology,
                      style: TextStyle(
                        fontSize: 10.sp,
                        fontWeight: FontWeight.w600,
                        color: const Color(0xFF245D83),
                      ),
                    ),
                  );
                }).toList(),
              ),
            ],
          ),
        ),
      ),
    );
  }
}