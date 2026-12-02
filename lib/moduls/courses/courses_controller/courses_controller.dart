import 'package:get/get.dart';

class CoursesController extends GetxController {
  // ============================================================
  // SELECTED CATEGORY
  // ============================================================

  var selectedCategory = 'All'.obs;

  // ============================================================
  // CATEGORIES
  // ============================================================

  final List<String> categories = [
    'All',
    'Development',
    'Design',
    'Data Science',
    'DevOps',
  ];

  // ============================================================
  // ALL COURSES
  // ============================================================

  final List<Map<String, dynamic>> allCourses = [
    // ==========================================================
    // 1. REACT JS
    // ==========================================================
    {
      'title': 'React.js - Complete Guide from Beginner to Advanced',

      'category': 'Development',

      'instructor': 'Anish Kumar',
      'instructorRole': 'Frontend Developer',

      'rating': '4.8',
      'reviews': '1.2K',

      'duration': '25 Hours',
      'lessons': '72 Lessons',
      'level': 'Beginner',

      'price': '₹499',
      'oldPrice': '₹999',
      'discount': '50% OFF',

      'tag': 'BESTSELLER',
      'tagColor': 0xFFEAB308,

      'imageColor': 0xFF0F172A,

      // ⭐ Course-specific image
      'image': 'assets/image/next.js.png',

      'description':
          'Master React.js from beginner to advanced level and build modern, scalable and professional web applications using real-world projects.',

      'learnPoints': [
        'Learn React.js from scratch',
        'Build reusable components',
        'Master React Hooks',
        'Work with APIs',
        'Build real-world projects',
        'Become job ready',
      ],
    },

    // ==========================================================
    // 2. NODE JS
    // ==========================================================
    {
      'title': 'Node.js - Backend Development Masterclass',

      'category': 'Development',

      'instructor': 'Ravi Sie',
      'instructorRole': 'Backend Developer',

      'rating': '4.7',
      'reviews': '987',

      'duration': '18 Hours',
      'lessons': '58 Lessons',
      'level': 'Intermediate',

      'price': '₹499',
      'oldPrice': '₹999',
      'discount': '50% OFF',

      'tag': 'POPULAR',
      'tagColor': 0xFF22C55E,

      'imageColor': 0xFF052E16,

      // ⭐ Course-specific image
      'image': 'assets/image/next.js.png',

      'description':
          'Learn Node.js and backend development by building powerful REST APIs, authentication systems and production-ready applications.',

      'learnPoints': [
        'Learn Node.js fundamentals',
        'Build REST APIs',
        'Work with Express.js',
        'Connect databases',
        'Authentication and authorization',
        'Deploy backend applications',
      ],
    },

    // ==========================================================
    // 3. UI/UX DESIGN
    // ==========================================================
    {
      'title': 'UI/UX Design Essentials with Figma',

      'category': 'Design',

      'instructor': 'Karan Verma',
      'instructorRole': 'UI/UX Designer',

      'rating': '4.9',
      'reviews': '850',

      'duration': '15 Hours',
      'lessons': '45 Lessons',
      'level': 'Beginner',

      'price': '₹399',
      'oldPrice': '₹799',
      'discount': '50% OFF',

      'tag': 'TRENDING',
      'tagColor': 0xFF3B82F6,

      'imageColor': 0xFF1E1B4B,

      // ⭐ Course-specific image
      'image': 'assets/image/next.js.png',

      'description':
          'Learn professional UI/UX design using Figma and create beautiful, user-friendly digital experiences from scratch.',

      'learnPoints': [
        'Understand UI/UX fundamentals',
        'Learn Figma from scratch',
        'Create wireframes',
        'Design modern interfaces',
        'Build responsive designs',
        'Create professional portfolios',
      ],
    },

    // ==========================================================
    // 4. PYTHON
    // ==========================================================
    {
      'title': 'Python for Beginners to Pro Masterclass',

      'category': 'Data Science',

      'instructor': 'Amit Mishra',
      'instructorRole': 'Python & Data Science Developer',

      'rating': '4.9',
      'reviews': '1.5K',

      'duration': '20 Hours',
      'lessons': '68 Lessons',
      'level': 'Beginner',

      'price': '₹399',
      'oldPrice': '₹799',
      'discount': '50% OFF',

      'tag': 'TRENDING',
      'tagColor': 0xFF3B82F6,

      'imageColor': 0xFF172554,

      // ⭐ Course-specific image
      'image': 'assets/image/next.js.png',

      'description':
          'Learn Python programming from the basics to advanced concepts with practical examples and real-world projects.',

      'learnPoints': [
        'Learn Python from scratch',
        'Understand OOP concepts',
        'Work with Python libraries',
        'Learn data handling',
        'Build real-world projects',
        'Prepare for Python interviews',
      ],
    },

    // ==========================================================
    // 5. NEXT JS
    // ==========================================================
    {
      'title': 'Next.js 14 – The Complete Guide',

      'category': 'Development',

      'instructor': 'Anish Kumar',
      'instructorRole': 'Full Stack Developer',

      'rating': '4.8',
      'reviews': '654',

      'duration': '15 Hours',
      'lessons': '65 Lessons',
      'level': 'Intermediate',

      'price': '₹599',
      'oldPrice': '₹1,199',
      'discount': '50% OFF',

      'tag': 'NEW',
      'tagColor': 0xFF06B6D4,

      'imageColor': 0xFF020617,

      // ⭐ Course-specific image
      'image': 'assets/image/next.js.png',

      'description':
          'Master Next.js 14 and learn how to build fast, scalable and modern full-stack web applications using real-world projects.',

      'learnPoints': [
        'Learn Next.js 14',
        'Understand App Router',
        'Build full-stack applications',
        'Work with APIs',
        'Database integration',
        'Deploy Next.js applications',
      ],
    },

    // ==========================================================
    // 6. DEVOPS
    // ==========================================================
    {
      'title': 'DevOps Bootcamp: Docker & Kubernetes',

      'category': 'DevOps',

      'instructor': 'Sanjay Dutta',
      'instructorRole': 'DevOps Engineer',

      'rating': '4.6',
      'reviews': '420',

      'duration': '30 Hours',
      'lessons': '90 Lessons',
      'level': 'Advanced',

      'price': '₹699',
      'oldPrice': '₹1,499',
      'discount': '53% OFF',

      'tag': 'POPULAR',
      'tagColor': 0xFF22C55E,

      'imageColor': 0xFF312E81,

      // ⭐ Course-specific image
      'image': 'assets/image/next.js.png',

      'description':
          'Learn DevOps concepts with Docker and Kubernetes and understand how modern applications are deployed and managed in production.',

      'learnPoints': [
        'Understand DevOps fundamentals',
        'Learn Docker',
        'Learn Kubernetes',
        'Create CI/CD pipelines',
        'Deploy applications',
        'Work with cloud infrastructure',
      ],
    },
  ];

  // ============================================================
  // FILTERED COURSES
  // ============================================================

  List<Map<String, dynamic>> get filteredCourses {
    if (selectedCategory.value == 'All') {
      return allCourses;
    }

    return allCourses
        .where((course) => course['category'] == selectedCategory.value)
        .toList();
  }

  // ============================================================
  // CHANGE CATEGORY
  // ============================================================

  void changeCategory(String categoryName) {
    selectedCategory.value = categoryName;
  }
}
