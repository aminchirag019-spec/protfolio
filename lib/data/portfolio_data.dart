import 'package:flutter/material.dart';

class ProjectData {
  final String name;
  final String description;
  final List<String> technologies;
  final IconData icon;
  final List<Color> gradientColors;
  final String? githubUrl;
  final String? liveUrl;
  final List<String> features;

  const ProjectData({
    required this.name,
    required this.description,
    required this.technologies,
    required this.icon,
    required this.gradientColors,
    this.githubUrl,
    this.liveUrl,
    this.features = const [],
  });
}

class SkillData {
  final String name;
  final double level;
  final IconData icon;

  const SkillData({
    required this.name,
    required this.level,
    required this.icon,
  });
}

class ExperienceData {
  final String title;
  final String company;
  final String duration;
  final String description;
  final IconData icon;
  final bool isEducation;

  const ExperienceData({
    required this.title,
    required this.company,
    required this.duration,
    required this.description,
    required this.icon,
    this.isEducation = false,
  });
}

class PortfolioData {
  static const String name = 'CHIRAG AMIN';
  static const String title = 'Flutter Developer';
  static const String tagline =
      'Building high-performance cross-platform apps with Flutter';
  static const String email = 'chiragamin301@gmail.com';
  static const String phone = '7046804719';
  static const String location = 'Ahmedabad, Gujarat';
  static const String githubUrl = 'https://github.com/aminchirag019-spec';
  static const String linkedinUrl = 'https://linkedin.com/in/chiragamin301';

  static const String aboutMe =
      'Aspiring Flutter Developer with a Master of Computer Application (MCA) background and hands-on experience in building high-performance, cross-platform mobile applications. Proficient in state management (BLoC), Firebase integration, and REST APIs.';

  static const String aboutMe2 =
      'Demonstrated ability to deliver end-to-end solutions, from UI conversion to real-time backend synchronization. Passionate about clean architecture, problem-solving, and crafting seamless user experiences that make a real impact.';

  static const List<SkillData> skills = [
    SkillData(name: 'Flutter', level: 0.92, icon: Icons.flutter_dash),
    SkillData(name: 'Dart', level: 0.90, icon: Icons.code),
    SkillData(
      name: 'BLoC / Provider',
      level: 0.85,
      icon: Icons.account_tree_rounded,
    ),
    SkillData(
      name: 'REST API Integration',
      level: 0.88,
      icon: Icons.api_rounded,
    ),
    SkillData(
      name: 'Firebase',
      level: 0.85,
      icon: Icons.local_fire_department_rounded,
    ),
    SkillData(name: 'UI/UX Design', level: 0.80, icon: Icons.design_services),
    SkillData(name: 'Git / GitHub', level: 0.82, icon: Icons.merge_type),
    SkillData(
      name: 'MongoDB / Hive',
      level: 0.75,
      icon: Icons.storage_rounded,
    ),
  ];

  static const List<String> techCategories = [
    'Dart',
    'JavaScript (ES6+)',
    'HTML5',
    'CSS3',
    'C/C++',
    'Flutter (BLoC, Provider)',
    'Node.js',
    'Firebase',
    'MongoDB',
    'Hive',
    'Git/GitHub',
    'VS Code',
    'Postman',
  ];

  static const List<ProjectData> projects = [
    ProjectData(
      name: 'KicksHub',
      description:
          'A full-featured footwear marketplace built with Flutter and Dart, featuring real-time notifications and local data persistence.',
      technologies: ['Flutter', 'Dart', 'Firebase FCM', 'Hive', 'MaterialApp.router'],
      icon: Icons.shopping_bag_rounded,
      gradientColors: [Color(0xFF6C63FF), Color(0xFF8B5CF6)],
      githubUrl: 'https://github.com/chiragamin301',
      features: [
        'Engineered full-featured footwear marketplace',
        'MaterialApp.router for scalable navigation',
        'Firebase Cloud Messaging (FCM) for notifications',
        'Hive for local cart data persistence',
      ],
    ),
    ProjectData(
      name: 'SkinFirst',
      description:
          'A dermatology healthcare app with BLoC state management, real-time doctor-patient chat module, and custom shimmer effects.',
      technologies: ['Flutter', 'BLoC', 'Firebase', 'Real-time Chat'],
      icon: Icons.health_and_safety_rounded,
      gradientColors: [Color(0xFF00D2FF), Color(0xFF00F5D4)],
      githubUrl: 'https://github.com/chiragamin301',
      features: [
        'BLoC State Management architecture',
        'Real-time Chat Module for consultations',
        'Custom reusable widgets',
        'Shimmer effects for enhanced UX',
      ],
    ),
    ProjectData(
      name: 'HomeServiceApp',
      description:
          'A service marketplace app with complex async startup management and robust Firebase authentication.',
      technologies: ['Flutter', 'Firebase Auth', 'Firestore', 'WidgetsBinding'],
      icon: Icons.home_repair_service_rounded,
      gradientColors: [Color(0xFFFF6B9D), Color(0xFFFF8E53)],
      githubUrl: 'https://github.com/chiragamin301',
      features: [
        'Complex async task management at startup',
        'Firebase user authentication',
        'Backend connectivity with Firestore',
        'WidgetsFlutterBinding management',
      ],
    ),
  ];

  static const List<ExperienceData> experience = [
    ExperienceData(
      title: 'Flutter Development Intern',
      company: 'MKS Digitech LLP',
      duration: '5 Months',
      description:
          'Contributed to mobile application development lifecycle using Flutter during a 5-month internship. Gained hands-on experience in real-world project delivery.',
      icon: Icons.work_rounded,
    ),
    ExperienceData(
      title: 'Student Developer',
      company: 'Patel Web Solution',
      duration: '6 Months',
      description:
          'Earned A+ Grade in Flutter App Development and Full Stack App Development courses. Built multiple projects with real-world architectures.',
      icon: Icons.school_rounded,
    ),
  ];

  static const List<ExperienceData> education = [
    ExperienceData(
      title: 'Master of Computer Application (MCA)',
      company: 'Lockmanya College of Computer Application',
      duration: '2025 – Present',
      description: 'Currently pursuing MCA with focus on advanced software development and mobile technologies.',
      icon: Icons.school_rounded,
      isEducation: true,
    ),
    ExperienceData(
      title: 'Bachelor of Computer Application (BCA)',
      company: 'Silver Oak University',
      duration: '2022 – 2025',
      description: 'Completed BCA with strong foundation in computer science, programming, and application development.',
      icon: Icons.school_rounded,
      isEducation: true,
    ),
  ];
}
