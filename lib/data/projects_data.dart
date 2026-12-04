import '../model/portfolio_project.dart';

const List<PortfolioProject> portfolioProjects = [

  PortfolioProject(
    title: 'WorkSphere',
    subtitle: 'Company Management System',
    description:
    'A company management platform designed to streamline employee workflows, service requests, proposals, quotations, payments, and project operations.',
    technologies: [
      'Flutter',
      'Node.js',
      'Express.js',
      'MongoDB',
      'JWT',
      'Cloudinary',
    ],
    screenshots: [
      'assets/images/userhome.jpeg',
      'assets/images/aboutworksphere.jpeg',
      'assets/images/servicerequest.jpeg',
      'assets/images/servicescreen.jpeg',
    ],
    githubUrl: 'https://github.com/itssatish-87/worksphere-app',
    demoUrl: '',
    features: [
      'Role-based authentication for Admin, Employee, and Users',
      'Service request management',
      'Proposal and quotation workflow',
      'Payment management',
      'Project tracking and management',
      'Secure JWT-based authentication',
    ],
  ),

  PortfolioProject(
    title: 'Raj Kisan Kendra',
    subtitle: 'Agriculture Product Catalogue App',
    description:
    'An agriculture-focused mobile application designed to help farmers explore agricultural products, discover product information, and access useful farming tips and guidance.',
    technologies: [
      'Flutter',
      'Dart',
      'Provider',
      'REST API',
      'Hindi & English',
    ],
    screenshots: [
      'assets/images/raj/homeenglish.jpeg',
      "assets/images/raj/homehindi.jpeg",
      'assets/images/raj/product.jpeg',
      'assets/images/raj/productdetails.jpeg',
      'assets/images/raj/profile.jpeg'
    ],
    githubUrl: 'https://github.com/itssatish-87/raj_kisan_kendra',
    demoUrl: '',
    features: [
      'Bilingual interface with Hindi and English support',
      'Agricultural product browsing and categories',
      'Product search and filtering',
      'Product availability and pricing information',
      'Product details and farming guidance',
      'Responsive UI with optimized product listings',
    ],
  ),


  PortfolioProject(
    title: 'Cartgo',
    subtitle: 'Shopping App',
    description:
    'A shopping application built with Flutter and Firebase, '
        'featuring product browsing and a user-friendly interface.',
    technologies: [
      'Flutter',
      'Dart',
      'Firebase',
    ],
    screenshots: [
      'assets/images/gocart1.png',
      'assets/images/gocart2.png',
      'assets/images/gocart3.png',
      'assets/images/gocart4.png',
    ],
    features: [
      'Product browsing',
      'User authentication',
      'Shopping cart',
      'Firebase integration',
    ],
    githubUrl: 'https://github.com/itssatish-87/cartgo',
    demoUrl: 'https://your-gocart-demo.com',
  ),

  PortfolioProject(
    title: 'Solar Master',
    subtitle: 'Solar Calculator App',
    description:
    'A Flutter application designed to help users explore '
        'solar solutions and calculate solar-related requirements.',
    technologies: [
      'Flutter',
      'Dart',
      'REST API',
    ],
    screenshots: [
      'assets/images/projects/solar_1.png',
      'assets/images/projects/solar_2.png',
    ],
    features: [
      'Solar calculation tools',
      'API integration',
      'Clean mobile interface',
    ],
    githubUrl: 'https://github.com/itssatish-87/solar-master-flutter-frontend',
    demoUrl: 'https://your-solar-demo.com',
  ),

  PortfolioProject(
    title: 'Weather App',
    subtitle: 'Weather Forecast Application',
    description:
    'A weather application that retrieves weather information '
        'using a REST API and displays it in a simple interface.',
    technologies: [
      'Flutter',
      'Dart',
      'REST API',
    ],
    screenshots: [
      'assets/images/projects/weather_1.png',
      'assets/images/projects/weather_2.png',
    ],
    features: [
      'Weather information',
      'REST API integration',
      'Location-based weather support',
    ],
    githubUrl: 'https://github.com/itssatish-87/flutter-weather-app',
    demoUrl: 'https://your-weather-demo.com',
  ),
];