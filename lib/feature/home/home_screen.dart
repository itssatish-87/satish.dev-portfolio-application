import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import 'contact_screen.dart';
import 'projects_screen.dart';
import 'skills_screen.dart';
import 'about_screen.dart';

import 'widgets/home_header.dart';
import 'widgets/hero_section.dart';
import 'widgets/social_links.dart';
import 'widgets/stats_section.dart';
import 'widgets/featured_projects.dart';
import 'widgets/home_bottom_nav.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  int currentIndex = 0;

  void _openProjectsTab() {
    setState(() {
      currentIndex = 1;
    });
  }

  Widget _buildHomeContent() {
    return SingleChildScrollView(
      padding: EdgeInsets.fromLTRB(14.w, 16.h, 14.w, 24.h),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const HomeHeader(),
          SizedBox(height: 24.h),

          const HeroSection(),
          SizedBox(height: 20.h),

          const SocialLinks(),
          SizedBox(height: 20.h),

          const StatsSection(),
          SizedBox(height: 28.h),

          FeaturedProjects(
            onViewAll: _openProjectsTab,
          ),
        ],
      ),
    );
  }

  Widget _getSelectedScreen() {
    switch (currentIndex) {
      case 1:
        return const ProjectsScreen();

      case 2:
        return const SkillsScreen();

      case 3:
        return const AboutScreen();

      case 4:
        return const ContactScreen();

      default:
        return _buildHomeContent();
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF7FBFF),
      body: SafeArea(
        child: _getSelectedScreen(),
      ),
      bottomNavigationBar: HomeBottomNav(
        currentIndex: currentIndex,
        onTap: (index) {
          setState(() {
            currentIndex = index;
          });
        },
      ),
    );
  }
}