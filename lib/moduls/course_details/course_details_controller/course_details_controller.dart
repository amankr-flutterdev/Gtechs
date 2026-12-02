import 'package:get/get.dart';

class CourseDetailsController extends GetxController {
  late Map<String, dynamic> course;

  @override
  void onInit() {
    super.onInit();

    course = Map<String, dynamic>.from(Get.arguments ?? {});
  }

  // Course description
  String get description {
    return course['description'] ??
        "Master this course from beginner to advanced with real-world projects, assignments, quizzes and interview preparation.";
  }

  // Course image
  String get image {
    return course['image'] ?? '';
  }

  // Course title
  String get title {
    return course['title'] ?? 'Course';
  }

  // Instructor
  String get instructor {
    return course['instructor'] ?? 'G Tech Academy';
  }

  // Rating
  String get rating {
    return course['rating']?.toString() ?? '4.8';
  }

  // Reviews
  String get reviews {
    return course['reviews']?.toString() ?? '0';
  }

  // Duration
  String get duration {
    return course['duration'] ?? '0h 00m';
  }

  // Lessons
  String get lessons {
    return course['lessons'] ?? '0 Lessons';
  }

  // Level
  String get level {
    return course['level'] ?? 'Beginner';
  }

  // Price
  String get price {
    return course['price'] ?? '₹0';
  }

  // Old Price
  String get oldPrice {
    return course['oldPrice'] ?? '';
  }

  // Tag
  String get tag {
    return course['tag'] ?? 'COURSE';
  }

  // Tag Color
  int get tagColor {
    return course['tagColor'] ?? 0xFF2563EB;
  }

  // Image Color / Video Background
  int get imageColor {
    return course['imageColor'] ?? 0xFF000000;
  }

  // What you'll learn
  List<String> get learnPoints {
    final points = course['learnPoints'];

    if (points is List) {
      return points.map((e) => e.toString()).toList();
    }

    return [
      "Build Real Projects",
      "Become Job Ready",
      "Interview Preparation",
      "Assignments & Quiz",
      "Certificate of Completion",
      "Lifetime Access",
    ];
  }
}
