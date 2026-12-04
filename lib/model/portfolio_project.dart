class PortfolioProject {
  final String title;
  final String subtitle;
  final String description;
  final List<String> technologies;
  final List<String> screenshots;
  final List<String> features;
  final String? githubUrl;
  final String? demoUrl;

  const PortfolioProject({
    required this.title,
    required this.subtitle,
    required this.description,
    required this.technologies,
    this.screenshots = const [],
    this.features = const [],
    this.githubUrl,
    this.demoUrl,
  });
}