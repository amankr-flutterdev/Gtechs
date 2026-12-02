import 'dart:async';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:get/get.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:video_player/video_player.dart';

import 'package:gtech_academy/moduls/download/download_controller/download_controller.dart';
import '../../pdf_viewer/pdf_viewer_screen/pdf_viewer_screen.dart';
import '../course_details_controller/course_details_controller.dart';

// ======================================================================
// COURSE DETAILS SCREEN
// ======================================================================

class CourseDetailsScreen extends StatefulWidget {
  const CourseDetailsScreen({super.key});

  @override
  State<CourseDetailsScreen> createState() => _CourseDetailsScreenState();
}

class _CourseDetailsScreenState extends State<CourseDetailsScreen> {
  late final CourseDetailsController controller;
  bool isCourseSelected = true;

  @override
  void initState() {
    super.initState();
    controller = Get.find<CourseDetailsController>();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        elevation: 0,
        backgroundColor: Colors.white,
        surfaceTintColor: Colors.transparent,
        scrolledUnderElevation: 0,
        leading: IconButton(
          icon: const Icon(
            Icons.arrow_back_ios_new_rounded,
            color: Colors.black,
            size: 20,
          ),
          onPressed: () => Get.back(),
        ),
        title: Text(
          isCourseSelected ? "Course Details" : "Course Content",
          style: GoogleFonts.poppins(
            color: const Color(0xFF111827),
            fontSize: 17,
            fontWeight: FontWeight.w600,
          ),
        ),
        actions: [
          IconButton(
            splashRadius: 20,
            onPressed: () {},
            icon: const Icon(
              Icons.share_outlined,
              color: Colors.black,
              size: 21,
            ),
          ),
          IconButton(
            splashRadius: 20,
            onPressed: () {},
            icon: const Icon(
              Icons.bookmark_border_rounded,
              color: Colors.black,
              size: 22,
            ),
          ),
          const SizedBox(width: 4),
        ],
      ),
      body: Column(
        children: [
          Container(
            color: Colors.white,
            padding: const EdgeInsets.fromLTRB(16, 8, 16, 8),
            child: _CourseContentToggle(
              isCourseSelected: isCourseSelected,
              onCourseTap: () {
                if (!isCourseSelected) setState(() => isCourseSelected = true);
              },
              onContentTap: () {
                if (isCourseSelected) setState(() => isCourseSelected = false);
              },
            ),
          ),
          Expanded(
            child: isCourseSelected
                ? _CourseDetailsView(controller: controller)
                : _CourseContentView(controller: controller),
          ),
        ],
      ),
      bottomNavigationBar: SafeArea(
        child: Container(
          padding: const EdgeInsets.fromLTRB(15, 12, 15, 12),
          decoration: BoxDecoration(
            color: Colors.white,
            boxShadow: [
              BoxShadow(
                color: Colors.black.withOpacity(0.08),
                blurRadius: 15,
                offset: const Offset(0, -3),
              ),
            ],
          ),
          child: Row(
            children: [
              Expanded(
                child: OutlinedButton.icon(
                  onPressed: () {},
                  icon: const Icon(Icons.favorite_border_rounded, size: 19),
                  label: Text(
                    "Wishlist",
                    style: GoogleFonts.poppins(
                      fontWeight: FontWeight.w500,
                      fontSize: 13,
                    ),
                  ),
                  style: OutlinedButton.styleFrom(
                    foregroundColor: const Color(0xFF111827),
                    padding: const EdgeInsets.symmetric(vertical: 15),
                    side: const BorderSide(color: Color(0xFFD1D5DB)),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(10),
                    ),
                  ),
                ),
              ),
              const SizedBox(width: 15),
              Expanded(
                child: ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.blue,
                    foregroundColor: Colors.white,
                    padding: const EdgeInsets.symmetric(vertical: 16),
                    elevation: 0,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(10),
                    ),
                  ),
                  onPressed: () {},
                  child: Text(
                    "Buy Now",
                    style: GoogleFonts.poppins(
                      color: Colors.white,
                      fontWeight: FontWeight.w600,
                      fontSize: 13,
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

// ======================================================================
// COURSE DETAILS VIEW
// ======================================================================

class _CourseDetailsView extends StatelessWidget {
  final CourseDetailsController controller;

  const _CourseDetailsView({required this.controller});

  @override
  Widget build(BuildContext context) {
    final course = controller.course;

    return SingleChildScrollView(
      physics: const ClampingScrollPhysics(),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Padding(
            padding: const EdgeInsets.fromLTRB(16, 8, 16, 0),
            child: ClipRRect(
              borderRadius: BorderRadius.circular(18),
              child: SizedBox(
                height: 220,
                width: double.infinity,
                child: Stack(
                  fit: StackFit.expand,
                  children: [
                    Container(color: Color(controller.imageColor)),
                    if (controller.image.isNotEmpty)
                      Image.asset(
                        controller.image,
                        fit: BoxFit.cover,
                        errorBuilder: (context, error, stackTrace) {
                          return Container(
                            color: Color(controller.imageColor),
                            child: const Center(
                              child: Icon(
                                Icons.image_not_supported_outlined,
                                color: Colors.white54,
                                size: 50,
                              ),
                            ),
                          );
                        },
                      ),
                    Container(
                      decoration: BoxDecoration(
                        gradient: LinearGradient(
                          begin: Alignment.topCenter,
                          end: Alignment.bottomCenter,
                          colors: [
                            Colors.black.withOpacity(0.05),
                            Colors.black.withOpacity(0.0),
                            Colors.black.withOpacity(0.35),
                          ],
                        ),
                      ),
                    ),
                    Positioned(
                      top: 12,
                      right: 12,
                      child: Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 10,
                          vertical: 5,
                        ),
                        decoration: BoxDecoration(
                          color: Color(controller.tagColor),
                          borderRadius: BorderRadius.circular(6),
                        ),
                        child: Text(
                          controller.tag,
                          style: GoogleFonts.poppins(
                            color: Colors.white,
                            fontWeight: FontWeight.bold,
                            fontSize: 10,
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
          Padding(
            padding: const EdgeInsets.fromLTRB(18, 16, 18, 30),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  controller.title,
                  style: GoogleFonts.poppins(
                    fontSize: 22,
                    fontWeight: FontWeight.bold,
                    color: const Color(0xFF111827),
                    height: 1.3,
                  ),
                ),
                const SizedBox(height: 15),
                Row(
                  children: [
                    const CircleAvatar(
                      radius: 18,
                      backgroundColor: Color(0xFFF1F5F9),
                      child: Icon(Icons.person, color: Colors.grey, size: 21),
                    ),
                    const SizedBox(width: 10),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            controller.instructor,
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                            style: GoogleFonts.poppins(
                              fontWeight: FontWeight.w600,
                              fontSize: 13,
                            ),
                          ),
                          Text(
                            course['instructorRole'] ?? "Full Stack Developer",
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                            style: GoogleFonts.poppins(
                              color: Colors.grey,
                              fontSize: 11,
                            ),
                          ),
                        ],
                      ),
                    ),
                    const Icon(
                      Icons.star_rounded,
                      color: Colors.orange,
                      size: 20,
                    ),
                    const SizedBox(width: 4),
                    Text(
                      "${controller.rating} (${controller.reviews})",
                      style: GoogleFonts.poppins(
                        fontWeight: FontWeight.w600,
                        fontSize: 12,
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 18),
                Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 12,
                    vertical: 14,
                  ),
                  decoration: BoxDecoration(
                    color: const Color(0xFFF8FAFC),
                    borderRadius: BorderRadius.circular(12),
                    border: Border.all(color: const Color(0xFFE2E8F0)),
                  ),
                  child: Row(
                    children: [
                      Expanded(
                        child: _InfoItem(
                          icon: Icons.schedule_rounded,
                          title: "Duration",
                          value: controller.duration,
                        ),
                      ),
                      Container(
                        height: 35,
                        width: 1,
                        color: const Color(0xFFE2E8F0),
                      ),
                      Expanded(
                        child: _InfoItem(
                          icon: Icons.video_library_rounded,
                          title: "Lessons",
                          value: controller.lessons,
                        ),
                      ),
                      Container(
                        height: 35,
                        width: 1,
                        color: const Color(0xFFE2E8F0),
                      ),
                      Expanded(
                        child: _InfoItem(
                          icon: Icons.bar_chart_rounded,
                          title: "Level",
                          value: controller.level,
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 20),
                Row(
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    Text(
                      controller.price,
                      style: GoogleFonts.poppins(
                        fontSize: 28,
                        fontWeight: FontWeight.bold,
                        color: const Color(0xFF111827),
                      ),
                    ),
                    if (controller.oldPrice.isNotEmpty) ...[
                      const SizedBox(width: 10),
                      Text(
                        controller.oldPrice,
                        style: GoogleFonts.poppins(
                          fontSize: 14,
                          decoration: TextDecoration.lineThrough,
                          color: Colors.grey,
                        ),
                      ),
                    ],
                    const SizedBox(width: 10),
                    Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 8,
                        vertical: 4,
                      ),
                      decoration: BoxDecoration(
                        color: Colors.green.shade100,
                        borderRadius: BorderRadius.circular(5),
                      ),
                      child: Text(
                        course['discount'] ?? "50% OFF",
                        style: GoogleFonts.poppins(
                          color: Colors.green,
                          fontWeight: FontWeight.bold,
                          fontSize: 10,
                        ),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 26),
                Text(
                  "About this course",
                  style: GoogleFonts.poppins(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                    color: const Color(0xFF111827),
                  ),
                ),
                const SizedBox(height: 10),
                Text(
                  controller.description,
                  style: GoogleFonts.poppins(
                    fontSize: 14,
                    color: Colors.grey.shade700,
                    height: 1.7,
                  ),
                ),
                const SizedBox(height: 26),
                Text(
                  "What you'll learn",
                  style: GoogleFonts.poppins(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                    color: const Color(0xFF111827),
                  ),
                ),
                const SizedBox(height: 12),
                ...controller.learnPoints.map(
                  (point) => Padding(
                    padding: const EdgeInsets.only(bottom: 11),
                    child: Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const Icon(
                          Icons.check_circle_rounded,
                          color: Colors.green,
                          size: 20,
                        ),
                        const SizedBox(width: 10),
                        Expanded(
                          child: Text(
                            point,
                            style: GoogleFonts.poppins(
                              fontSize: 14,
                              color: const Color(0xFF374151),
                              height: 1.4,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

// ======================================================================
// COURSE CONTENT VIEW
// ======================================================================

class _CourseContentView extends StatelessWidget {
  final CourseDetailsController controller;

  const _CourseContentView({required this.controller});

  @override
  Widget build(BuildContext context) {
    final int totalLessons = _extractLessonCount(controller.lessons);

    return ListView(
      physics: const ClampingScrollPhysics(),
      padding: const EdgeInsets.fromLTRB(16, 10, 16, 30),
      children: [
        const SizedBox(height: 12),
        ...List.generate(
          totalLessons,
          (index) => _VideoCard(
            number: index + 1,
            title: _videoTitle(index),
            duration: _videoDuration(index),
            image: controller.image,
            isLocked: index != 0,
            pdfUrl: _pdfUrl(index),
            onTap: () {
              if (index != 0) return;
              _openVideo(
                lectureNumber: index + 1,
                title: _videoTitle(index),
                duration: _videoDuration(index),
                courseTitle: controller.title,
                thumbnail: controller.image,
                totalLessons: totalLessons,
              );
            },
            onWatchTap: () {
              if (index != 0) return;
              _openVideo(
                lectureNumber: index + 1,
                title: _videoTitle(index),
                duration: _videoDuration(index),
                courseTitle: controller.title,
                thumbnail: controller.image,
                totalLessons: totalLessons,
              );
            },
          ),
        ),
      ],
    );
  }

  void _openVideo({
    required int lectureNumber,
    required String title,
    required String duration,
    required String courseTitle,
    required String thumbnail,
    required int totalLessons,
  }) {
    Get.to(
      () => const VideoPlayScreen(),
      binding: VideoPlayBinding(
        lectureNumber: lectureNumber,
        title: title,
        duration: duration,
        courseTitle: courseTitle,
        thumbnail: thumbnail,
        totalLessons: totalLessons,
        isLocked: false,
      ),
      transition: Transition.cupertino,
      duration: const Duration(milliseconds: 320),
    );
  }

  int _extractLessonCount(String lessons) {
    final match = RegExp(r'\d+').firstMatch(lessons);
    if (match != null) {
      final parsed = int.tryParse(match.group(0) ?? '');
      if (parsed != null && parsed > 0) return parsed;
    }
    return 12;
  }

  String _videoTitle(int index) {
    final titles = [
      "Introduction & Course Overview",
      "Getting Started With The Basics",
      "Understanding The Fundamentals",
      "Setting Up Development Environment",
      "Variables, Data Types & Operators",
      "Functions & Important Concepts",
      "Working With Real World Examples",
      "Building Your First Project",
      "Advanced Concepts Explained",
      "Project Development Part 1",
      "Project Development Part 2",
      "Final Project & Conclusion",
    ];
    if (index < titles.length) return titles[index];
    return "Lesson ${index + 1} - Advanced Topic";
  }

  String _videoDuration(int index) {
    final durations = [
      "12:45",
      "18:20",
      "24:15",
      "16:40",
      "21:35",
      "19:50",
      "28:10",
      "32:25",
      "26:40",
      "35:15",
      "30:20",
      "22:50",
    ];
    return durations[index % durations.length];
  }

  String _pdfUrl(int index) {
    final urls = [
      "https://www.w3.org/WAI/ER/tests/xhtml/testfiles/resources/pdf/dummy.pdf",
      "https://www.w3.org/WAI/ER/tests/xhtml/testfiles/resources/pdf/dummy.pdf",
      "https://www.w3.org/WAI/ER/tests/xhtml/testfiles/resources/pdf/dummy.pdf",
      "https://www.w3.org/WAI/ER/tests/xhtml/testfiles/resources/pdf/dummy.pdf",
      "https://www.w3.org/WAI/ER/tests/xhtml/testfiles/resources/pdf/dummy.pdf",
      "https://www.w3.org/WAI/ER/tests/xhtml/testfiles/resources/pdf/dummy.pdf",
      "https://www.w3.org/WAI/ER/tests/xhtml/testfiles/resources/pdf/dummy.pdf",
      "https://www.w3.org/WAI/ER/tests/xhtml/testfiles/resources/pdf/dummy.pdf",
      "https://www.w3.org/WAI/ER/tests/xhtml/testfiles/resources/pdf/dummy.pdf",
      "https://www.w3.org/WAI/ER/tests/xhtml/testfiles/resources/pdf/dummy.pdf",
      "https://www.w3.org/WAI/ER/tests/xhtml/testfiles/resources/pdf/dummy.pdf",
      "https://www.w3.org/WAI/ER/tests/xhtml/testfiles/resources/pdf/dummy.pdf",
    ];
    return urls[index % urls.length];
  }
}

// ======================================================================
// COURSE / CONTENT TOGGLE
// ======================================================================

class _CourseContentToggle extends StatelessWidget {
  final bool isCourseSelected;
  final VoidCallback onCourseTap;
  final VoidCallback onContentTap;

  const _CourseContentToggle({
    required this.isCourseSelected,
    required this.onCourseTap,
    required this.onContentTap,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 52,
      padding: const EdgeInsets.all(4),
      decoration: BoxDecoration(
        color: const Color(0xFFF1F5F9),
        borderRadius: BorderRadius.circular(15),
        border: Border.all(color: const Color(0xFFE2E8F0)),
      ),
      child: Row(
        children: [
          Expanded(
            child: GestureDetector(
              behavior: HitTestBehavior.opaque,
              onTap: onCourseTap,
              child: AnimatedContainer(
                duration: const Duration(milliseconds: 280),
                curve: Curves.easeOutCubic,
                decoration: BoxDecoration(
                  color: isCourseSelected ? Colors.blue : Colors.transparent,
                  borderRadius: BorderRadius.circular(11),
                  boxShadow: isCourseSelected
                      ? [
                          BoxShadow(
                            color: Colors.blue.withOpacity(0.25),
                            blurRadius: 10,
                            offset: const Offset(0, 3),
                          ),
                        ]
                      : [],
                ),
                child: Center(
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Icon(
                        Icons.menu_book_rounded,
                        size: 18,
                        color: isCourseSelected
                            ? Colors.white
                            : const Color(0xFF64748B),
                      ),
                      const SizedBox(width: 7),
                      Text(
                        "Course",
                        style: GoogleFonts.poppins(
                          color: isCourseSelected
                              ? Colors.white
                              : const Color(0xFF64748B),
                          fontSize: 13,
                          fontWeight: isCourseSelected
                              ? FontWeight.w600
                              : FontWeight.w500,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ),
          const SizedBox(width: 4),
          Expanded(
            child: GestureDetector(
              behavior: HitTestBehavior.opaque,
              onTap: onContentTap,
              child: AnimatedContainer(
                duration: const Duration(milliseconds: 280),
                curve: Curves.easeOutCubic,
                decoration: BoxDecoration(
                  color: !isCourseSelected ? Colors.blue : Colors.transparent,
                  borderRadius: BorderRadius.circular(11),
                  boxShadow: !isCourseSelected
                      ? [
                          BoxShadow(
                            color: Colors.blue.withOpacity(0.25),
                            blurRadius: 10,
                            offset: const Offset(0, 3),
                          ),
                        ]
                      : [],
                ),
                child: Center(
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Icon(
                        Icons.play_circle_outline_rounded,
                        size: 19,
                        color: !isCourseSelected
                            ? Colors.white
                            : const Color(0xFF64748B),
                      ),
                      const SizedBox(width: 7),
                      Text(
                        "Content",
                        style: GoogleFonts.poppins(
                          color: !isCourseSelected
                              ? Colors.white
                              : const Color(0xFF64748B),
                          fontSize: 13,
                          fontWeight: !isCourseSelected
                              ? FontWeight.w600
                              : FontWeight.w500,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

// ======================================================================
// INFO ITEM
// ======================================================================

class _InfoItem extends StatelessWidget {
  final IconData icon;
  final String title;
  final String value;

  const _InfoItem({
    required this.icon,
    required this.title,
    required this.value,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Icon(icon, size: 18, color: Colors.blue),
        const SizedBox(height: 5),
        Text(
          title,
          style: GoogleFonts.poppins(fontSize: 9, color: Colors.grey),
        ),
        const SizedBox(height: 2),
        Text(
          value,
          maxLines: 1,
          overflow: TextOverflow.ellipsis,
          textAlign: TextAlign.center,
          style: GoogleFonts.poppins(
            fontSize: 10,
            fontWeight: FontWeight.w600,
            color: const Color(0xFF111827),
          ),
        ),
      ],
    );
  }
}

// ======================================================================
// VIDEO CARD
// ======================================================================

class _VideoCard extends StatelessWidget {
  final int number;
  final String title;
  final String duration;
  final String image;
  final bool isLocked;
  final String pdfUrl;
  final VoidCallback onTap;
  final VoidCallback onWatchTap;

  const _VideoCard({
    required this.number,
    required this.title,
    required this.duration,
    required this.image,
    required this.isLocked,
    required this.pdfUrl,
    required this.onTap,
    required this.onWatchTap,
  });

  void _showSmallSnack(String title, String message) {
    Get.snackbar(
      title,
      message,
      snackPosition: SnackPosition.BOTTOM,
      backgroundColor: Colors.red,
      colorText: Colors.white,
      duration: const Duration(seconds: 2),
      margin: const EdgeInsets.all(12),
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
      borderRadius: 8,
      titleText: Text(
        title,
        style: GoogleFonts.poppins(
          color: Colors.white,
          fontSize: 12,
          fontWeight: FontWeight.w600,
        ),
      ),
      messageText: Text(
        message,
        style: GoogleFonts.poppins(
          color: Colors.white,
          fontSize: 11,
          fontWeight: FontWeight.w400,
        ),
      ),
    );
  }

  void _openPdf(BuildContext context) {
    if (isLocked) {
      _showSmallSnack(
        "Locked",
        "This lecture is locked. Please buy the course first.",
      );
      return;
    }
    if (pdfUrl.trim().isEmpty) {
      _showSmallSnack("Error", "PDF link not available");
      return;
    }
    Get.to(
      () => PdfViewerScreen(pdfUrl: pdfUrl, title: "Lecture $number - PDF"),
      transition: Transition.cupertino,
      duration: const Duration(milliseconds: 320),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(bottom: 16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: const Color(0xFFE2E8F0)),
      ),
      child: InkWell(
        borderRadius: BorderRadius.circular(16),
        onTap: onTap,
        child: Padding(
          padding: const EdgeInsets.all(14),
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Stack(
                children: [
                  ClipRRect(
                    borderRadius: BorderRadius.circular(12),
                    child: SizedBox(
                      width: 135,
                      height: 90,
                      child: image.isNotEmpty
                          ? Image.asset(
                              image,
                              fit: BoxFit.cover,
                              errorBuilder: (context, error, stackTrace) {
                                return Container(
                                  color: const Color(0xFF0F172A),
                                  child: const Icon(
                                    Icons.play_circle_outline_rounded,
                                    color: Colors.white,
                                    size: 40,
                                  ),
                                );
                              },
                            )
                          : Container(
                              color: const Color(0xFF0F172A),
                              child: const Icon(
                                Icons.play_circle_outline_rounded,
                                color: Colors.white,
                                size: 40,
                              ),
                            ),
                    ),
                  ),
                  Positioned.fill(
                    child: Container(
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(12),
                        color: Colors.black.withOpacity(isLocked ? 0.5 : 0.15),
                      ),
                    ),
                  ),
                  Positioned.fill(
                    child: Center(
                      child: Container(
                        height: 42,
                        width: 42,
                        decoration: BoxDecoration(
                          color: isLocked
                              ? Colors.black.withOpacity(0.75)
                              : Colors.blue,
                          shape: BoxShape.circle,
                        ),
                        child: Icon(
                          isLocked
                              ? Icons.lock_rounded
                              : Icons.play_arrow_rounded,
                          color: Colors.white,
                          size: isLocked ? 20 : 28,
                        ),
                      ),
                    ),
                  ),
                ],
              ),
              const SizedBox(width: 16),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        Text(
                          "Lecture $number",
                          style: GoogleFonts.poppins(
                            fontSize: 14,
                            color: Colors.blue,
                            fontWeight: FontWeight.w700,
                          ),
                        ),
                        const Spacer(),
                        if (isLocked)
                          Container(
                            padding: const EdgeInsets.symmetric(
                              horizontal: 6,
                              vertical: 2,
                            ),
                            decoration: BoxDecoration(
                              color: Colors.grey.shade200,
                              borderRadius: BorderRadius.circular(4),
                            ),
                            child: Row(
                              mainAxisSize: MainAxisSize.min,
                              children: [
                                const Icon(
                                  Icons.lock_rounded,
                                  size: 10,
                                  color: Colors.grey,
                                ),
                                const SizedBox(width: 3),
                                Text(
                                  "Locked",
                                  style: GoogleFonts.poppins(
                                    fontSize: 9,
                                    color: Colors.grey.shade700,
                                    fontWeight: FontWeight.w600,
                                  ),
                                ),
                              ],
                            ),
                          ),
                      ],
                    ),
                    const SizedBox(height: 6),
                    Text(
                      title,
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                      style: GoogleFonts.poppins(
                        fontSize: 14,
                        fontWeight: FontWeight.w600,
                        color: const Color(0xFF111827),
                        height: 1.35,
                      ),
                    ),
                    const SizedBox(height: 10),
                    Row(
                      children: [
                        const Icon(
                          Icons.access_time_rounded,
                          size: 15,
                          color: Color(0xFF374151),
                        ),
                        const SizedBox(width: 5),
                        Text(
                          duration,
                          style: GoogleFonts.poppins(
                            fontSize: 11,
                            color: const Color(0xFF374151),
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                        const Spacer(),
                        GestureDetector(
                          onTap: onWatchTap,
                          child: Container(
                            padding: const EdgeInsets.symmetric(
                              horizontal: 10,
                              vertical: 6,
                            ),
                            decoration: BoxDecoration(
                              color: isLocked
                                  ? const Color(0xFF9CA3AF)
                                  : Colors.black,
                              borderRadius: BorderRadius.circular(7),
                            ),
                            child: Row(
                              mainAxisSize: MainAxisSize.min,
                              children: [
                                Icon(
                                  isLocked
                                      ? Icons.lock_rounded
                                      : Icons.play_circle_fill_rounded,
                                  size: 14,
                                  color: Colors.white,
                                ),
                                const SizedBox(width: 4),
                                Text(
                                  isLocked ? "Locked" : "Watch",
                                  style: GoogleFonts.poppins(
                                    fontSize: 10,
                                    fontWeight: FontWeight.w600,
                                    color: Colors.white,
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ),
                        const SizedBox(width: 8),
                        GestureDetector(
                          onTap: () => _openPdf(context),
                          child: Container(
                            padding: const EdgeInsets.symmetric(
                              horizontal: 10,
                              vertical: 6,
                            ),
                            decoration: BoxDecoration(
                              color: isLocked
                                  ? const Color(0xFF9CA3AF)
                                  : Colors.black,
                              borderRadius: BorderRadius.circular(7),
                            ),
                            child: Row(
                              mainAxisSize: MainAxisSize.min,
                              children: [
                                Icon(
                                  isLocked
                                      ? Icons.lock_rounded
                                      : Icons.picture_as_pdf_rounded,
                                  size: 14,
                                  color: Colors.white,
                                ),
                                const SizedBox(width: 4),
                                Text(
                                  "PDF",
                                  style: GoogleFonts.poppins(
                                    fontSize: 10,
                                    fontWeight: FontWeight.w600,
                                    color: Colors.white,
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

// ======================================================================
// VIDEO PLAY CONTROLLER (GetX)
// ======================================================================

class VideoPlayController extends GetxController {
  final int lectureNumber;
  final String title;
  final String duration;
  final String courseTitle;
  final String thumbnail;
  final int totalLessons;
  final bool isLocked;

  VideoPlayController({
    required this.lectureNumber,
    required this.title,
    required this.duration,
    required this.courseTitle,
    required this.thumbnail,
    required this.totalLessons,
    this.isLocked = false,
  });

  // ── Video controller ──
  VideoPlayerController? videoController;
  final RxBool videoReady = false.obs;

  // ── UI state ──
  final RxBool isPlaying = false.obs;
  final RxBool showControls = true.obs;
  final RxBool isFullscreen = false.obs;
  final RxBool captionsOn = false.obs;
  final RxBool looping = false.obs;
  final RxDouble speed = 1.0.obs;
  final RxString quality = 'Auto'.obs;
  final RxDouble progress = 0.0.obs;

  final RxBool showLeftRipple = false.obs;
  final RxBool showRightRipple = false.obs;

  final RxString currentCaption = ''.obs;
  static const List<Map<String, dynamic>> _captionTrack = [
    {'start': 0, 'end': 4, 'text': 'Welcome to Lecture 1 of this course.'},
    {
      'start': 4,
      'end': 8,
      'text': 'In this lecture, we will cover the basics.',
    },
    {
      'start': 8,
      'end': 12,
      'text': 'We will start with an introduction to the topic.',
    },
    {
      'start': 12,
      'end': 16,
      'text': 'Then we will look at some practical examples.',
    },
    {
      'start': 16,
      'end': 20,
      'text': 'Make sure to follow along with the code.',
    },
    {'start': 20, 'end': 25, 'text': 'Let us begin with the first concept.'},
    {
      'start': 25,
      'end': 30,
      'text': 'The main idea is to understand the fundamentals.',
    },
    {
      'start': 30,
      'end': 35,
      'text': 'Practice is key to mastering this subject.',
    },
    {'start': 35, 'end': 40, 'text': 'Now let us see a real-world example.'},
    {'start': 40, 'end': 45, 'text': 'This is how it works in production.'},
    {
      'start': 45,
      'end': 50,
      'text': 'Any questions so far? Great, let us continue.',
    },
    {'start': 50, 'end': 55, 'text': 'Moving on to the next important topic.'},
    {'start': 55, 'end': 60, 'text': 'Remember to take notes as we go.'},
    {
      'start': 60,
      'end': 65,
      'text': 'This will be useful in the next lecture.',
    },
    {'start': 65, 'end': 70, 'text': 'Alright, that wraps up this section.'},
    {'start': 70, 'end': 75, 'text': 'Let us move to the next part.'},
    {
      'start': 75,
      'end': 80,
      'text': 'Keep practicing and see you in the next video!',
    },
  ];

  Timer? _hideTimer;
  Timer? _leftRippleTimer;
  Timer? _rightRippleTimer;

  bool get locked => isLocked;

  bool isLectureLocked(int num) => num != 1;

  String get currentTimeString {
    if (videoController != null && videoReady.value) {
      final pos = videoController!.value.position;
      final m = pos.inMinutes.remainder(60).toString().padLeft(2, '0');
      final s = pos.inSeconds.remainder(60).toString().padLeft(2, '0');
      return "$m:$s";
    }
    final cur = (progress.value * totalSeconds).round();
    final m = (cur ~/ 60).toString().padLeft(2, '0');
    final s = (cur % 60).toString().padLeft(2, '0');
    return "$m:$s";
  }

  int get totalSeconds {
    final parts = duration.split(':');
    if (parts.length == 2) {
      return int.parse(parts[0]) * 60 + int.parse(parts[1]);
    }
    return 0;
  }

  @override
  void onInit() {
    super.onInit();
    if (!locked) _initVideo();
  }

  @override
  void onClose() {
    videoController?.removeListener(_videoListener);
    videoController?.pause();
    videoController?.dispose();
    _hideTimer?.cancel();
    _leftRippleTimer?.cancel();
    _rightRippleTimer?.cancel();
    SystemChrome.setPreferredOrientations([DeviceOrientation.portraitUp]);
    SystemChrome.setEnabledSystemUIMode(SystemUiMode.edgeToEdge);
    super.onClose();
  }

  String _videoAssetForLecture(int lecture) {
    const List<String> assetVideos = ['assets/video/lecture1.mp4'];
    return assetVideos[(lecture - 1) % assetVideos.length];
  }

  Future<void> _initVideo() async {
    try {
      final assetPath = _videoAssetForLecture(lectureNumber);
      videoController = VideoPlayerController.asset(assetPath);
      await videoController!.initialize();

      if (isClosed) return;

      await videoController!.setLooping(looping.value);
      await videoController!.setVolume(1.0);
      await videoController!.setPlaybackSpeed(speed.value);

      videoReady.value = true;

      await videoController!.play();
      isPlaying.value = true;
      startHideTimer();

      videoController!.addListener(_videoListener);
    } catch (e) {
      debugPrint('Video init failed: $e');
      videoReady.value = false;
    }
  }

  void _videoListener() {
    final v = videoController;
    if (v == null || !v.value.isInitialized) return;
    final dur = v.value.duration.inMilliseconds;
    if (dur == 0) return;

    final posSec = v.value.position.inMilliseconds / 1000.0;
    final caption = captionsOn.value ? _captionAt(posSec) : '';

    progress.value = v.value.position.inMilliseconds / dur;
    isPlaying.value = v.value.isPlaying;
    currentCaption.value = caption;
  }

  String _captionAt(double seconds) {
    if (_captionTrack.isEmpty) return '';
    final cycle = seconds % 80;
    for (final c in _captionTrack) {
      final s = (c['start'] as int).toDouble();
      final e = (c['end'] as int).toDouble();
      if (cycle >= s && cycle < e) return c['text'] as String;
    }
    return '';
  }

  void togglePlay() {
    if (locked) {
      showLockedSnack();
      return;
    }
    final v = videoController;
    if (v == null || !videoReady.value) return;

    if (v.value.isPlaying) {
      v.pause();
      isPlaying.value = false;
    } else {
      v.play();
      isPlaying.value = true;
    }
    startHideTimer();
  }

  void startHideTimer() {
    _hideTimer?.cancel();
    if (isPlaying.value) {
      _hideTimer = Timer(const Duration(seconds: 3), () {
        showControls.value = false;
      });
    }
  }

  void toggleControls() {
    showControls.value = !showControls.value;
    if (showControls.value) startHideTimer();
  }

  void seekForward10() {
    final v = videoController;
    if (locked || v == null || !videoReady.value) return;
    final cur = v.value.position;
    final dur = v.value.duration;
    var newPos = cur + const Duration(seconds: 10);
    if (newPos > dur) newPos = dur;
    v.seekTo(newPos);
    showRightRipple.value = true;
    _rightRippleTimer?.cancel();
    _rightRippleTimer = Timer(const Duration(milliseconds: 500), () {
      showRightRipple.value = false;
    });
  }

  void seekBackward10() {
    final v = videoController;
    if (locked || v == null || !videoReady.value) return;
    final cur = v.value.position;
    var newPos = cur - const Duration(seconds: 10);
    if (newPos < Duration.zero) newPos = Duration.zero;
    v.seekTo(newPos);
    showLeftRipple.value = true;
    _leftRippleTimer?.cancel();
    _leftRippleTimer = Timer(const Duration(milliseconds: 500), () {
      showLeftRipple.value = false;
    });
  }

  void seekTo(double value) {
    final v = videoController;
    if (v == null || !videoReady.value) return;
    final dur = v.value.duration;
    final pos = Duration(milliseconds: (value * dur.inMilliseconds).round());
    v.seekTo(pos);
  }

  Future<void> toggleFullscreen() async {
    if (isFullscreen.value) {
      await SystemChrome.setPreferredOrientations([
        DeviceOrientation.portraitUp,
      ]);
      await SystemChrome.setEnabledSystemUIMode(SystemUiMode.edgeToEdge);
      isFullscreen.value = false;
    } else {
      await SystemChrome.setPreferredOrientations([
        DeviceOrientation.landscapeLeft,
        DeviceOrientation.landscapeRight,
      ]);
      await SystemChrome.setEnabledSystemUIMode(SystemUiMode.immersiveSticky);
      isFullscreen.value = true;
    }
  }

  void setSpeed(double v) {
    speed.value = v;
    videoController?.setPlaybackSpeed(v);
  }

  void setQuality(String v) => quality.value = v;

  void setCaptions(bool v) {
    captionsOn.value = v;
    if (!v) currentCaption.value = '';
  }

  void setLooping(bool v) {
    looping.value = v;
    videoController?.setLooping(v);
  }

  void showLockedSnack() {
    Get.snackbar(
      "Locked",
      "This lecture is locked. Please buy the course first.",
      snackPosition: SnackPosition.BOTTOM,
      backgroundColor: Colors.orange.shade700,
      colorText: Colors.white,
      duration: const Duration(seconds: 2),
      margin: const EdgeInsets.all(12),
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
      borderRadius: 8,
      titleText: Text(
        "Locked",
        style: GoogleFonts.poppins(
          color: Colors.white,
          fontSize: 12,
          fontWeight: FontWeight.w600,
        ),
      ),
      messageText: Text(
        "This lecture is locked. Please buy the course first.",
        style: GoogleFonts.poppins(
          color: Colors.white,
          fontSize: 11,
          fontWeight: FontWeight.w400,
        ),
      ),
    );
  }

  String lessonTitle(int index) {
    final titles = [
      "Introduction & Course Overview",
      "Getting Started With The Basics",
      "Understanding The Fundamentals",
      "Setting Up Development Environment",
      "Variables, Data Types & Operators",
      "Functions & Important Concepts",
      "Working With Real World Examples",
      "Building Your First Project",
      "Advanced Concepts Explained",
      "Project Development Part 1",
      "Project Development Part 2",
      "Final Project & Conclusion",
    ];
    if (index < titles.length) return titles[index];
    return "Lesson ${index + 1} - Advanced Topic";
  }

  String lessonDuration(int index) {
    final durations = [
      "12:45",
      "18:20",
      "24:15",
      "16:40",
      "21:35",
      "19:50",
      "28:10",
      "32:25",
      "26:40",
      "35:15",
      "30:20",
      "22:50",
    ];
    return durations[index % durations.length];
  }

  void goToLecture(int n) {
    if (isLectureLocked(n)) {
      showLockedSnack();
      return;
    }
    if (Get.isRegistered<VideoPlayController>()) {
      Get.delete<VideoPlayController>(force: true);
    }
    Get.put<VideoPlayController>(
      VideoPlayController(
        lectureNumber: n,
        title: lessonTitle(n - 1),
        duration: lessonDuration(n - 1),
        courseTitle: courseTitle,
        thumbnail: thumbnail,
        totalLessons: totalLessons,
        isLocked: isLectureLocked(n),
      ),
    );
    Get.off(
      () => const VideoPlayScreen(),
      transition: Transition.cupertino,
      duration: const Duration(milliseconds: 320),
    );
  }

  // ══════════════════════════════════════════════════════════════
  // DOWNLOAD — Quality Selection + Progress
  // ══════════════════════════════════════════════════════════════

  static const List<Map<String, String>> _qualityOptions = [
    {'label': '1080p', 'tag': 'Full HD', 'size': '150 MB'},
    {'label': '720p', 'tag': 'HD', 'size': '85 MB'},
    {'label': '480p', 'tag': 'Medium', 'size': '45 MB'},
    {'label': '360p', 'tag': 'Low', 'size': '25 MB'},
  ];

  void showDownloadQualityDialog() {
    if (locked) {
      showLockedSnack();
      return;
    }

    final downloadCtrl = Get.put(DownloadController());
    final String id = 'v$lectureNumber';

    // Already downloaded?
    if (downloadCtrl.downloadedVideos.any((item) => item.id == id)) {
      Get.snackbar(
        "Already Downloaded",
        "This lecture is already in your downloads",
        snackPosition: SnackPosition.BOTTOM,
        backgroundColor: Colors.orange.shade700,
        colorText: Colors.white,
        duration: const Duration(seconds: 2),
        margin: const EdgeInsets.all(12),
        borderRadius: 8,
        icon: const Icon(Icons.info_outline_rounded, color: Colors.white),
      );
      return;
    }

    Get.bottomSheet(
      Container(
        decoration: const BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
        ),
        child: SafeArea(
          top: false,
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // ── HANDLE ──
              Center(
                child: Container(
                  margin: const EdgeInsets.only(top: 10, bottom: 8),
                  width: 40,
                  height: 4,
                  decoration: BoxDecoration(
                    color: Colors.grey.shade300,
                    borderRadius: BorderRadius.circular(2),
                  ),
                ),
              ),
              // ── HEADER ──
              Padding(
                padding: const EdgeInsets.fromLTRB(20, 6, 20, 4),
                child: Row(
                  children: [
                    Container(
                      padding: const EdgeInsets.all(8),
                      decoration: BoxDecoration(
                        color: Colors.blue.withOpacity(0.1),
                        shape: BoxShape.circle,
                      ),
                      child: const Icon(
                        Icons.download_rounded,
                        color: Colors.blue,
                        size: 20,
                      ),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            "Download Lecture $lectureNumber",
                            style: GoogleFonts.poppins(
                              fontSize: 15,
                              fontWeight: FontWeight.w600,
                              color: const Color(0xFF111827),
                            ),
                          ),
                          const SizedBox(height: 2),
                          Text(
                            "Select the quality to download",
                            style: GoogleFonts.poppins(
                              fontSize: 11.5,
                              color: Colors.grey.shade600,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 12),
              const Divider(height: 1, color: Color(0xFFE2E8F0)),
              const SizedBox(height: 12),
              // ── QUALITY OPTIONS ──
              ..._qualityOptions.map((q) => _qualityTile(q)),
              const SizedBox(height: 8),
              // ── CANCEL ──
              Padding(
                padding: const EdgeInsets.fromLTRB(20, 4, 20, 14),
                child: SizedBox(
                  width: double.infinity,
                  height: 44,
                  child: OutlinedButton(
                    onPressed: () => Get.back(),
                    style: OutlinedButton.styleFrom(
                      foregroundColor: const Color(0xFF374151),
                      side: const BorderSide(color: Color(0xFFD1D5DB)),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(10),
                      ),
                    ),
                    child: Text(
                      "Cancel",
                      style: GoogleFonts.poppins(
                        fontSize: 13,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
      backgroundColor: Colors.transparent,
      isScrollControlled: true,
      isDismissible: true,
      enableDrag: true,
    );
  }

  Widget _qualityTile(Map<String, String> q) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(16, 0, 16, 10),
      child: InkWell(
        borderRadius: BorderRadius.circular(12),
        onTap: () {
          Get.back(); // close sheet
          _startDownload(q['label']!, q['size']!);
        },
        child: Container(
          padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
          decoration: BoxDecoration(
            color: const Color(0xFFF8FAFC),
            borderRadius: BorderRadius.circular(12),
            border: Border.all(color: const Color(0xFFE2E8F0)),
          ),
          child: Row(
            children: [
              Container(
                width: 42,
                height: 42,
                decoration: BoxDecoration(
                  color: Colors.blue.withOpacity(0.1),
                  borderRadius: BorderRadius.circular(8),
                ),
                child: Center(
                  child: Text(
                    q['label']!,
                    style: GoogleFonts.poppins(
                      fontSize: 10.5,
                      fontWeight: FontWeight.w700,
                      color: Colors.blue,
                    ),
                  ),
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      q['label']!,
                      style: GoogleFonts.poppins(
                        fontSize: 13.5,
                        fontWeight: FontWeight.w600,
                        color: const Color(0xFF111827),
                      ),
                    ),
                    const SizedBox(height: 2),
                    Text(
                      "${q['tag']} • ${q['size']}",
                      style: GoogleFonts.poppins(
                        fontSize: 11,
                        color: Colors.grey.shade600,
                      ),
                    ),
                  ],
                ),
              ),
              const Icon(Icons.download_rounded, size: 20, color: Colors.blue),
            ],
          ),
        ),
      ),
    );
  }

  void _startDownload(String qualityLabel, String size) {
    final downloadCtrl = Get.put(DownloadController());
    final String id = 'v$lectureNumber';

    final RxDouble dlProgress = 0.0.obs;
    final RxBool isDownloading = true.obs;

    Get.dialog(
      PopScope(
        canPop: false,
        child: Dialog(
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(14),
          ),
          child: Padding(
            padding: const EdgeInsets.all(22),
            child: Obx(() {
              if (isDownloading.value) {
                return Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    const Icon(
                      Icons.download_rounded,
                      color: Colors.blue,
                      size: 42,
                    ),
                    const SizedBox(height: 14),
                    Text(
                      "Downloading...",
                      style: GoogleFonts.poppins(
                        fontSize: 15,
                        fontWeight: FontWeight.w600,
                        color: const Color(0xFF111827),
                      ),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      "$qualityLabel • $size",
                      style: GoogleFonts.poppins(
                        fontSize: 11.5,
                        color: Colors.grey.shade600,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                    const SizedBox(height: 6),
                    Text(
                      title,
                      textAlign: TextAlign.center,
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                      style: GoogleFonts.poppins(
                        fontSize: 12,
                        color: Colors.grey.shade600,
                      ),
                    ),
                    const SizedBox(height: 20),
                    ClipRRect(
                      borderRadius: BorderRadius.circular(4),
                      child: LinearProgressIndicator(
                        value: dlProgress.value,
                        minHeight: 6,
                        backgroundColor: Colors.grey.shade200,
                        valueColor: const AlwaysStoppedAnimation(Colors.blue),
                      ),
                    ),
                    const SizedBox(height: 10),
                    Text(
                      "${(dlProgress.value * 100).toStringAsFixed(0)}%",
                      style: GoogleFonts.poppins(
                        fontSize: 13,
                        fontWeight: FontWeight.w600,
                        color: Colors.blue,
                      ),
                    ),
                  ],
                );
              } else {
                return Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Container(
                      padding: const EdgeInsets.all(12),
                      decoration: BoxDecoration(
                        color: Colors.green.withOpacity(0.1),
                        shape: BoxShape.circle,
                      ),
                      child: const Icon(
                        Icons.check_circle_rounded,
                        color: Colors.green,
                        size: 42,
                      ),
                    ),
                    const SizedBox(height: 14),
                    Text(
                      "Downloaded!",
                      style: GoogleFonts.poppins(
                        fontSize: 15,
                        fontWeight: FontWeight.w600,
                        color: const Color(0xFF111827),
                      ),
                    ),
                    const SizedBox(height: 6),
                    Text(
                      "Saved to Downloads",
                      style: GoogleFonts.poppins(
                        fontSize: 12,
                        color: Colors.grey.shade600,
                      ),
                    ),
                  ],
                );
              }
            }),
          ),
        ),
      ),
      barrierDismissible: false,
    );

    // Simulate progress
    Timer.periodic(const Duration(milliseconds: 80), (timer) {
      dlProgress.value += 0.05;
      if (dlProgress.value >= 1.0) {
        dlProgress.value = 1.0;
        timer.cancel();

        downloadCtrl.addDownloadedVideo(
          id: id,
          title: title,
          subtitle: 'Lecture $lectureNumber • $qualityLabel • $courseTitle',
          thumbnail: thumbnail,
          size: size,
        );

        isDownloading.value = false;

        Timer(const Duration(milliseconds: 900), () {
          if (Get.isDialogOpen ?? false) Get.back();
          Get.snackbar(
            "Download Complete",
            "Lecture $lectureNumber ($qualityLabel) saved to Downloads",
            snackPosition: SnackPosition.BOTTOM,
            backgroundColor: Colors.green,
            colorText: Colors.white,
            duration: const Duration(seconds: 2),
            margin: const EdgeInsets.all(12),
            borderRadius: 8,
            icon: const Icon(Icons.check_circle_rounded, color: Colors.white),
          );
        });
      }
    });
  }
}

// ======================================================================
// VIDEO PLAY BINDING
// ======================================================================

class VideoPlayBinding extends Bindings {
  final int lectureNumber;
  final String title;
  final String duration;
  final String courseTitle;
  final String thumbnail;
  final int totalLessons;
  final bool isLocked;

  VideoPlayBinding({
    required this.lectureNumber,
    required this.title,
    required this.duration,
    required this.courseTitle,
    required this.thumbnail,
    required this.totalLessons,
    this.isLocked = false,
  });

  @override
  void dependencies() {
    Get.put<VideoPlayController>(
      VideoPlayController(
        lectureNumber: lectureNumber,
        title: title,
        duration: duration,
        courseTitle: courseTitle,
        thumbnail: thumbnail,
        totalLessons: totalLessons,
        isLocked: isLocked,
      ),
    );
  }
}

// ======================================================================
// VIDEO PLAY SCREEN (GetView)
// ======================================================================

class VideoPlayScreen extends GetView<VideoPlayController> {
  const VideoPlayScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Obx(() {
      if (controller.isFullscreen.value) {
        return Scaffold(
          backgroundColor: Colors.black,
          body: _buildVideoArea(context),
        );
      }
      return Scaffold(
        backgroundColor: Colors.white,
        body: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _buildVideoArea(context),
            Expanded(
              child: SingleChildScrollView(
                physics: const ClampingScrollPhysics(),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Padding(
                      padding: const EdgeInsets.fromLTRB(18, 18, 18, 0),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Container(
                            padding: const EdgeInsets.symmetric(
                              horizontal: 9,
                              vertical: 4,
                            ),
                            decoration: BoxDecoration(
                              color:
                                  (controller.locked
                                          ? Colors.orange
                                          : Colors.blue)
                                      .withOpacity(0.10),
                              borderRadius: BorderRadius.circular(6),
                            ),
                            child: Row(
                              mainAxisSize: MainAxisSize.min,
                              children: [
                                if (controller.locked) ...[
                                  const Icon(
                                    Icons.lock_rounded,
                                    size: 11,
                                    color: Colors.orange,
                                  ),
                                  const SizedBox(width: 4),
                                ],
                                Text(
                                  controller.locked
                                      ? "LECTURE ${controller.lectureNumber} · LOCKED"
                                      : "LECTURE ${controller.lectureNumber}",
                                  style: GoogleFonts.poppins(
                                    color: controller.locked
                                        ? Colors.orange
                                        : Colors.blue,
                                    fontSize: 9,
                                    fontWeight: FontWeight.w700,
                                    letterSpacing: 1,
                                  ),
                                ),
                              ],
                            ),
                          ),
                          const SizedBox(height: 12),
                          Text(
                            controller.title,
                            style: GoogleFonts.poppins(
                              fontSize: 19,
                              fontWeight: FontWeight.bold,
                              color: const Color(0xFF111827),
                              height: 1.3,
                            ),
                          ),
                          const SizedBox(height: 12),
                          Row(
                            children: [
                              const Icon(
                                Icons.access_time_rounded,
                                size: 15,
                                color: Color(0xFF374151),
                              ),
                              const SizedBox(width: 5),
                              Text(
                                controller.duration,
                                style: GoogleFonts.poppins(
                                  fontSize: 12,
                                  color: const Color(0xFF374151),
                                  fontWeight: FontWeight.w600,
                                ),
                              ),
                              const SizedBox(width: 16),
                              const Icon(
                                Icons.play_circle_outline_rounded,
                                size: 15,
                                color: Color(0xFF374151),
                              ),
                              const SizedBox(width: 5),
                              Text(
                                "Lecture ${controller.lectureNumber} of ${controller.totalLessons}",
                                style: GoogleFonts.poppins(
                                  fontSize: 12,
                                  color: const Color(0xFF374151),
                                  fontWeight: FontWeight.w600,
                                ),
                              ),
                            ],
                          ),
                          const SizedBox(height: 12),

                          // ── DOWNLOAD BUTTON (opens quality sheet) ──
                          if (!controller.locked)
                            Align(
                              alignment: Alignment.centerRight,
                              child: SizedBox(
                                height: 28,
                                child: ElevatedButton.icon(
                                  onPressed:
                                      controller.showDownloadQualityDialog,
                                  icon: const Icon(
                                    Icons.download_rounded,
                                    size: 13,
                                    color: Colors.white,
                                  ),
                                  label: Text(
                                    "Download",
                                    style: GoogleFonts.poppins(
                                      fontSize: 10,
                                      fontWeight: FontWeight.w600,
                                      color: Colors.white,
                                    ),
                                  ),
                                  style: ElevatedButton.styleFrom(
                                    backgroundColor: Colors.black,
                                    foregroundColor: Colors.white,
                                    elevation: 0,
                                    padding: const EdgeInsets.symmetric(
                                      horizontal: 10,
                                    ),
                                    minimumSize: const Size(0, 28),
                                    tapTargetSize:
                                        MaterialTapTargetSize.shrinkWrap,
                                    shape: RoundedRectangleBorder(
                                      borderRadius: BorderRadius.circular(7),
                                    ),
                                  ),
                                ),
                              ),
                            ),

                          if (controller.locked) _buildLockedBox(),

                          const SizedBox(height: 22),
                          Text(
                            "About this lecture",
                            style: GoogleFonts.poppins(
                              fontSize: 16,
                              fontWeight: FontWeight.bold,
                              color: const Color(0xFF111827),
                            ),
                          ),
                          const SizedBox(height: 10),
                          Text(
                            "In this lecture, you will learn about "
                            "${controller.title.toLowerCase()}. This lecture is an important "
                            "part of the course with practical examples and step-by-step "
                            "explanations. Watch the full video and practice along with it "
                            "to get the most out of this session.",
                            style: GoogleFonts.poppins(
                              fontSize: 13,
                              color: Colors.grey.shade700,
                              height: 1.65,
                            ),
                          ),
                          const SizedBox(height: 26),
                        ],
                      ),
                    ),

                    // UP NEXT
                    Container(
                      padding: const EdgeInsets.fromLTRB(18, 18, 18, 30),
                      color: const Color(0xFFF8FAFC),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            "Up Next",
                            style: GoogleFonts.poppins(
                              fontSize: 16,
                              fontWeight: FontWeight.bold,
                              color: const Color(0xFF111827),
                            ),
                          ),
                          const SizedBox(height: 12),
                          ...List.generate(controller.totalLessons, (i) {
                            final int lecNum = i + 1;
                            final bool isCurrent =
                                lecNum == controller.lectureNumber;
                            final bool isThisLocked = controller
                                .isLectureLocked(lecNum);

                            return GestureDetector(
                              onTap: isCurrent
                                  ? null
                                  : () => controller.goToLecture(lecNum),
                              child: _buildUpNextCard(
                                lecNum: lecNum,
                                isCurrent: isCurrent,
                                isThisLocked: isThisLocked,
                                index: i,
                              ),
                            );
                          }),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      );
    });
  }

  Widget _buildLockedBox() {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: Colors.orange.withOpacity(0.08),
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: Colors.orange.withOpacity(0.35)),
      ),
      child: Row(
        children: [
          const Icon(Icons.lock_rounded, color: Colors.orange, size: 22),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  "This lecture is locked",
                  style: GoogleFonts.poppins(
                    fontSize: 12.5,
                    fontWeight: FontWeight.w600,
                    color: const Color(0xFF111827),
                  ),
                ),
                const SizedBox(height: 2),
                Text(
                  "Buy the course to unlock all lectures",
                  style: GoogleFonts.poppins(
                    fontSize: 11,
                    color: Colors.grey.shade700,
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(width: 8),
          ElevatedButton(
            onPressed: () {
              Get.snackbar(
                "Buy Course",
                "Purchase flow coming soon",
                snackPosition: SnackPosition.BOTTOM,
                backgroundColor: Colors.blue,
                colorText: Colors.white,
                duration: const Duration(seconds: 2),
                margin: const EdgeInsets.all(12),
                borderRadius: 8,
              );
            },
            style: ElevatedButton.styleFrom(
              backgroundColor: Colors.blue,
              foregroundColor: Colors.white,
              elevation: 0,
              padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(8),
              ),
            ),
            child: Text(
              "Buy Now",
              style: GoogleFonts.poppins(
                fontSize: 11,
                fontWeight: FontWeight.w600,
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildUpNextCard({
    required int lecNum,
    required bool isCurrent,
    required bool isThisLocked,
    required int index,
  }) {
    return Container(
      margin: const EdgeInsets.only(bottom: 10),
      padding: const EdgeInsets.all(10),
      decoration: BoxDecoration(
        color: isCurrent ? const Color(0xFFEFF6FF) : Colors.white,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(
          color: isCurrent
              ? Colors.blue.withOpacity(0.5)
              : const Color(0xFFE2E8F0),
        ),
      ),
      child: Row(
        children: [
          Stack(
            children: [
              ClipRRect(
                borderRadius: BorderRadius.circular(8),
                child: SizedBox(
                  width: 90,
                  height: 58,
                  child: controller.thumbnail.isNotEmpty
                      ? Image.asset(
                          controller.thumbnail,
                          fit: BoxFit.cover,
                          errorBuilder: (context, error, stackTrace) {
                            return Container(
                              color: const Color(0xFF0F172A),
                              child: const Icon(
                                Icons.play_circle_outline_rounded,
                                color: Colors.white,
                                size: 26,
                              ),
                            );
                          },
                        )
                      : Container(
                          color: const Color(0xFF0F172A),
                          child: const Icon(
                            Icons.play_circle_outline_rounded,
                            color: Colors.white,
                            size: 26,
                          ),
                        ),
                ),
              ),
              if (isThisLocked)
                Positioned.fill(
                  child: Container(
                    decoration: BoxDecoration(
                      color: Colors.black.withOpacity(0.5),
                      borderRadius: BorderRadius.circular(8),
                    ),
                    child: const Center(
                      child: Icon(
                        Icons.lock_rounded,
                        color: Colors.white,
                        size: 22,
                      ),
                    ),
                  ),
                ),
            ],
          ),
          const SizedBox(width: 10),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Text(
                      "Lecture $lecNum",
                      style: GoogleFonts.poppins(
                        fontSize: 10,
                        color: isThisLocked ? Colors.grey : Colors.blue,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                    if (isCurrent) ...[
                      const SizedBox(width: 6),
                      Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 5,
                          vertical: 1,
                        ),
                        decoration: BoxDecoration(
                          color: Colors.blue,
                          borderRadius: BorderRadius.circular(4),
                        ),
                        child: Text(
                          "Now Playing",
                          style: GoogleFonts.poppins(
                            fontSize: 8,
                            color: Colors.white,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ),
                    ],
                    if (isThisLocked && !isCurrent) ...[
                      const SizedBox(width: 6),
                      Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 5,
                          vertical: 1,
                        ),
                        decoration: BoxDecoration(
                          color: Colors.grey.shade300,
                          borderRadius: BorderRadius.circular(4),
                        ),
                        child: Text(
                          "Locked",
                          style: GoogleFonts.poppins(
                            fontSize: 8,
                            color: Colors.black87,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ),
                    ],
                  ],
                ),
                const SizedBox(height: 3),
                Text(
                  controller.lessonTitle(index),
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                  style: GoogleFonts.poppins(
                    fontSize: 12,
                    fontWeight: FontWeight.w600,
                    color: isThisLocked
                        ? Colors.grey.shade600
                        : const Color(0xFF111827),
                    height: 1.3,
                  ),
                ),
                const SizedBox(height: 3),
                Row(
                  children: [
                    Icon(
                      Icons.access_time_rounded,
                      size: 11,
                      color: isThisLocked
                          ? Colors.grey
                          : const Color(0xFF374151),
                    ),
                    const SizedBox(width: 4),
                    Text(
                      controller.lessonDuration(index),
                      style: GoogleFonts.poppins(
                        fontSize: 10,
                        color: isThisLocked
                            ? Colors.grey
                            : const Color(0xFF374151),
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
          const SizedBox(width: 8),
          Container(
            height: 32,
            width: 32,
            decoration: BoxDecoration(
              color: isCurrent
                  ? Colors.blue
                  : isThisLocked
                  ? Colors.grey.shade400
                  : Colors.blue,
              shape: BoxShape.circle,
            ),
            child: Icon(
              isCurrent
                  ? Icons.equalizer_rounded
                  : isThisLocked
                  ? Icons.lock_rounded
                  : Icons.play_arrow_rounded,
              color: Colors.white,
              size: 18,
            ),
          ),
        ],
      ),
    );
  }

  // ────────────────────────────────────────────────────────
  // VIDEO AREA
  // ────────────────────────────────────────────────────────

  Widget _buildVideoArea(BuildContext context) {
    final double topPad = MediaQuery.of(context).padding.top;

    return Container(
      width: double.infinity,
      height: controller.isFullscreen.value ? double.infinity : null,
      color: Colors.black,
      child: controller.isFullscreen.value
          ? Stack(fit: StackFit.expand, children: _videoStackChildren(topPad))
          : AspectRatio(
              aspectRatio: 16 / 10,
              child: Stack(
                fit: StackFit.expand,
                children: _videoStackChildren(topPad),
              ),
            ),
    );
  }

  List<Widget> _videoStackChildren(double topPad) {
    final vc = controller.videoController;

    return [
      // ── VIDEO SURFACE ──
      if (controller.videoReady.value && vc != null)
        Center(
          child: AspectRatio(
            aspectRatio: vc.value.aspectRatio,
            child: VideoPlayer(vc),
          ),
        )
      else if (controller.thumbnail.isNotEmpty)
        Opacity(
          opacity: controller.locked ? 0.35 : 0.85,
          child: Image.asset(
            controller.thumbnail,
            fit: BoxFit.cover,
            errorBuilder: (_, __, ___) => Container(color: Colors.black),
          ),
        ),

      // ── Loading ──
      if (!controller.videoReady.value && !controller.locked)
        Center(
          child: SizedBox(
            height: 36,
            width: 36,
            child: CircularProgressIndicator(
              color: Colors.white.withOpacity(0.8),
              strokeWidth: 2.5,
            ),
          ),
        ),

      // ── Dark overlay ──
      if (controller.showControls.value || !controller.isPlaying.value)
        Container(
          color: Colors.black.withOpacity(controller.locked ? 0.55 : 0.2),
        ),

      // ── Tap areas ──
      if (!controller.locked)
        Positioned.fill(
          child: Row(
            children: [
              Expanded(
                child: GestureDetector(
                  behavior: HitTestBehavior.translucent,
                  onTap: controller.toggleControls,
                  onDoubleTap: controller.seekBackward10,
                  child: controller.showLeftRipple.value
                      ? Container(
                          color: Colors.white.withOpacity(0.06),
                          alignment: Alignment.center,
                          child: Column(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              const Icon(
                                Icons.replay_10_rounded,
                                color: Colors.white,
                                size: 32,
                              ),
                              const SizedBox(height: 4),
                              Text(
                                "10 seconds",
                                style: GoogleFonts.poppins(
                                  color: Colors.white,
                                  fontSize: 11,
                                ),
                              ),
                            ],
                          ),
                        )
                      : const SizedBox.expand(),
                ),
              ),
              Expanded(
                child: GestureDetector(
                  behavior: HitTestBehavior.translucent,
                  onTap: controller.toggleControls,
                  onDoubleTap: controller.seekForward10,
                  child: controller.showRightRipple.value
                      ? Container(
                          color: Colors.white.withOpacity(0.06),
                          alignment: Alignment.center,
                          child: Column(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              const Icon(
                                Icons.forward_10_rounded,
                                color: Colors.white,
                                size: 32,
                              ),
                              const SizedBox(height: 4),
                              Text(
                                "10 seconds",
                                style: GoogleFonts.poppins(
                                  color: Colors.white,
                                  fontSize: 11,
                                ),
                              ),
                            ],
                          ),
                        )
                      : const SizedBox.expand(),
                ),
              ),
            ],
          ),
        ),

      // ── Lock overlay ──
      if (controller.locked)
        Center(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Container(
                height: 76,
                width: 76,
                decoration: BoxDecoration(
                  color: Colors.black.withOpacity(0.7),
                  shape: BoxShape.circle,
                  border: Border.all(
                    color: Colors.white.withOpacity(0.4),
                    width: 1.5,
                  ),
                ),
                child: const Icon(
                  Icons.lock_rounded,
                  color: Colors.white,
                  size: 36,
                ),
              ),
              const SizedBox(height: 12),
              Text(
                "Locked Lecture",
                style: GoogleFonts.poppins(
                  color: Colors.white,
                  fontSize: controller.isFullscreen.value ? 18 : 15,
                  fontWeight: FontWeight.w600,
                ),
              ),
              const SizedBox(height: 4),
              Text(
                "Buy the course to unlock",
                style: GoogleFonts.poppins(
                  color: Colors.white70,
                  fontSize: controller.isFullscreen.value ? 13 : 11,
                ),
              ),
            ],
          ),
        ),

      // ── Live captions ──
      if (controller.captionsOn.value &&
          !controller.locked &&
          controller.currentCaption.value.isNotEmpty)
        Positioned(
          bottom: controller.showControls.value ? 100 : 30,
          left: 24,
          right: 24,
          child: Center(
            child: AnimatedSwitcher(
              duration: const Duration(milliseconds: 200),
              child: Container(
                key: ValueKey(controller.currentCaption.value),
                padding: const EdgeInsets.symmetric(
                  horizontal: 14,
                  vertical: 8,
                ),
                decoration: BoxDecoration(
                  color: Colors.black.withOpacity(0.78),
                  borderRadius: BorderRadius.circular(6),
                ),
                child: Text(
                  controller.currentCaption.value,
                  textAlign: TextAlign.center,
                  style: GoogleFonts.poppins(
                    color: Colors.white,
                    fontSize: controller.isFullscreen.value ? 17 : 14,
                    fontWeight: FontWeight.w500,
                    height: 1.4,
                  ),
                ),
              ),
            ),
          ),
        ),

      // ── Top bar ──
      if (controller.showControls.value)
        Positioned(
          top: 0,
          left: 0,
          right: 0,
          child: AnimatedOpacity(
            opacity: controller.showControls.value ? 1 : 0,
            duration: const Duration(milliseconds: 200),
            child: Container(
              padding: EdgeInsets.only(
                top: topPad + 2,
                left: 4,
                right: 4,
                bottom: 8,
              ),
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  begin: Alignment.topCenter,
                  end: Alignment.bottomCenter,
                  colors: [Colors.black.withOpacity(0.75), Colors.transparent],
                ),
              ),
              child: Row(
                children: [
                  IconButton(
                    padding: EdgeInsets.zero,
                    constraints: const BoxConstraints(
                      minWidth: 40,
                      minHeight: 40,
                    ),
                    icon: const Icon(
                      Icons.arrow_back,
                      color: Colors.white,
                      size: 22,
                    ),
                    onPressed: () async {
                      if (controller.isFullscreen.value) {
                        await controller.toggleFullscreen();
                      }
                      Get.back();
                    },
                  ),
                  const SizedBox(width: 4),
                  Expanded(
                    child: Row(
                      children: [
                        Text(
                          "Lecture ${controller.lectureNumber}",
                          style: GoogleFonts.poppins(
                            color: Colors.white,
                            fontSize: 14,
                            fontWeight: FontWeight.w600,
                          ),
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                        ),
                        if (controller.locked) ...[
                          const SizedBox(width: 6),
                          Container(
                            padding: const EdgeInsets.symmetric(
                              horizontal: 6,
                              vertical: 2,
                            ),
                            decoration: BoxDecoration(
                              color: Colors.orange,
                              borderRadius: BorderRadius.circular(4),
                            ),
                            child: Row(
                              mainAxisSize: MainAxisSize.min,
                              children: [
                                const Icon(
                                  Icons.lock_rounded,
                                  size: 9,
                                  color: Colors.white,
                                ),
                                const SizedBox(width: 3),
                                Text(
                                  "Locked",
                                  style: GoogleFonts.poppins(
                                    color: Colors.white,
                                    fontSize: 8,
                                    fontWeight: FontWeight.w700,
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ],
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),

      // ── Center controls ──
      if (!controller.locked &&
          (controller.showControls.value || !controller.isPlaying.value))
        Center(
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              if (controller.showControls.value)
                _circleBtn(Icons.replay_10_rounded, controller.seekBackward10),
              if (controller.showControls.value) const SizedBox(width: 24),
              GestureDetector(
                onTap: controller.togglePlay,
                child: Container(
                  height: controller.isFullscreen.value ? 72 : 64,
                  width: controller.isFullscreen.value ? 72 : 64,
                  decoration: BoxDecoration(
                    color: Colors.black.withOpacity(0.55),
                    shape: BoxShape.circle,
                    border: Border.all(
                      color: Colors.white.withOpacity(0.4),
                      width: 1.5,
                    ),
                  ),
                  child: Icon(
                    controller.isPlaying.value
                        ? Icons.pause_rounded
                        : Icons.play_arrow_rounded,
                    color: Colors.white,
                    size: controller.isFullscreen.value ? 44 : 38,
                  ),
                ),
              ),
              if (controller.showControls.value) const SizedBox(width: 24),
              if (controller.showControls.value)
                _circleBtn(Icons.forward_10_rounded, controller.seekForward10),
            ],
          ),
        ),

      // ── Bottom controls ──
      if (!controller.locked && controller.showControls.value)
        Positioned(
          left: 0,
          right: 0,
          bottom: 0,
          child: AnimatedOpacity(
            opacity: controller.showControls.value ? 1 : 0,
            duration: const Duration(milliseconds: 200),
            child: Container(
              padding: const EdgeInsets.fromLTRB(8, 30, 8, 6),
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  begin: Alignment.bottomCenter,
                  end: Alignment.topCenter,
                  colors: [Colors.black.withOpacity(0.85), Colors.transparent],
                ),
              ),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  SliderTheme(
                    data: SliderTheme.of(Get.context!).copyWith(
                      trackHeight: 3,
                      thumbShape: const RoundSliderThumbShape(
                        enabledThumbRadius: 6,
                      ),
                      overlayShape: const RoundSliderOverlayShape(
                        overlayRadius: 14,
                      ),
                      activeTrackColor: Colors.red,
                      inactiveTrackColor: Colors.white30,
                      thumbColor: Colors.red,
                      overlayColor: Colors.red.withOpacity(0.2),
                    ),
                    child: Slider(
                      value: controller.progress.value.clamp(0.0, 1.0),
                      onChanged: (v) {
                        controller.progress.value = v;
                        controller.seekTo(v);
                        controller.startHideTimer();
                      },
                    ),
                  ),
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 4),
                    child: Row(
                      children: [
                        IconButton(
                          padding: EdgeInsets.zero,
                          constraints: const BoxConstraints(
                            minWidth: 36,
                            minHeight: 36,
                          ),
                          icon: Icon(
                            controller.isPlaying.value
                                ? Icons.pause_rounded
                                : Icons.play_arrow_rounded,
                            color: Colors.white,
                            size: 24,
                          ),
                          onPressed: controller.togglePlay,
                        ),
                        IconButton(
                          padding: EdgeInsets.zero,
                          constraints: const BoxConstraints(
                            minWidth: 36,
                            minHeight: 36,
                          ),
                          icon: const Icon(
                            Icons.skip_next_rounded,
                            color: Colors.white,
                            size: 24,
                          ),
                          onPressed: () {
                            if (controller.lectureNumber <
                                controller.totalLessons) {
                              controller.goToLecture(
                                controller.lectureNumber + 1,
                              );
                            }
                          },
                        ),
                        const SizedBox(width: 6),
                        Text(
                          "${controller.currentTimeString} / ${controller.duration}",
                          style: GoogleFonts.poppins(
                            color: Colors.white,
                            fontSize: 11.5,
                            fontWeight: FontWeight.w500,
                          ),
                        ),
                        const Spacer(),
                        IconButton(
                          padding: EdgeInsets.zero,
                          constraints: const BoxConstraints(
                            minWidth: 36,
                            minHeight: 36,
                          ),
                          icon: Icon(
                            controller.captionsOn.value
                                ? Icons.closed_caption_rounded
                                : Icons.closed_caption_off_rounded,
                            color: controller.captionsOn.value
                                ? Colors.white
                                : Colors.white70,
                            size: 22,
                          ),
                          onPressed: () {
                            controller.setCaptions(
                              !controller.captionsOn.value,
                            );
                            controller.startHideTimer();
                          },
                        ),
                        IconButton(
                          padding: EdgeInsets.zero,
                          constraints: const BoxConstraints(
                            minWidth: 36,
                            minHeight: 36,
                          ),
                          icon: const Icon(
                            Icons.settings_rounded,
                            color: Colors.white,
                            size: 22,
                          ),
                          onPressed: () => _openSettings(),
                        ),
                        IconButton(
                          padding: EdgeInsets.zero,
                          constraints: const BoxConstraints(
                            minWidth: 36,
                            minHeight: 36,
                          ),
                          icon: Icon(
                            controller.isFullscreen.value
                                ? Icons.fullscreen_exit_rounded
                                : Icons.fullscreen_rounded,
                            color: Colors.white,
                            size: 26,
                          ),
                          onPressed: controller.toggleFullscreen,
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
    ];
  }

  void _openSettings() {
    Get.bottomSheet(
      _SettingsSheet(
        speed: controller.speed.value,
        quality: controller.quality.value,
        captionsOn: controller.captionsOn.value,
        looping: controller.looping.value,
        onSpeedChanged: controller.setSpeed,
        onQualityChanged: controller.setQuality,
        onCaptionsChanged: controller.setCaptions,
        onLoopingChanged: controller.setLooping,
      ),
      backgroundColor: Colors.transparent,
      isScrollControlled: true,
      isDismissible: true,
      enableDrag: true,
    );
  }

  Widget _circleBtn(IconData icon, VoidCallback onTap) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        height: 44,
        width: 44,
        decoration: BoxDecoration(
          color: Colors.black.withOpacity(0.5),
          shape: BoxShape.circle,
        ),
        child: Icon(icon, color: Colors.white, size: 22),
      ),
    );
  }
}

// ======================================================================
// SETTINGS SHEET
// ======================================================================

class _SettingsSheet extends StatefulWidget {
  final double speed;
  final String quality;
  final bool captionsOn;
  final bool looping;
  final ValueChanged<double> onSpeedChanged;
  final ValueChanged<String> onQualityChanged;
  final ValueChanged<bool> onCaptionsChanged;
  final ValueChanged<bool> onLoopingChanged;

  const _SettingsSheet({
    required this.speed,
    required this.quality,
    required this.captionsOn,
    required this.looping,
    required this.onSpeedChanged,
    required this.onQualityChanged,
    required this.onCaptionsChanged,
    required this.onLoopingChanged,
  });

  @override
  State<_SettingsSheet> createState() => _SettingsSheetState();
}

class _SettingsSheetState extends State<_SettingsSheet> {
  late double _speed;
  late String _quality;
  late bool _captionsOn;
  late bool _looping;

  final List<double> _speeds = [0.25, 0.5, 0.75, 1.0, 1.25, 1.5, 1.75, 2.0];
  final List<String> _qualities = [
    'Auto',
    '1080p',
    '720p',
    '480p',
    '360p',
    '240p',
  ];

  @override
  void initState() {
    super.initState();
    _speed = widget.speed;
    _quality = widget.quality;
    _captionsOn = widget.captionsOn;
    _looping = widget.looping;
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: const BoxDecoration(
        color: Color(0xFF212121),
        borderRadius: BorderRadius.vertical(top: Radius.circular(18)),
      ),
      child: SafeArea(
        top: false,
        child: ConstrainedBox(
          constraints: BoxConstraints(
            maxHeight: MediaQuery.of(context).size.height * 0.7,
          ),
          child: SingleChildScrollView(
            physics: const ClampingScrollPhysics(),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Center(
                  child: Container(
                    margin: const EdgeInsets.only(top: 10, bottom: 6),
                    width: 40,
                    height: 4,
                    decoration: BoxDecoration(
                      color: Colors.white24,
                      borderRadius: BorderRadius.circular(2),
                    ),
                  ),
                ),
                Padding(
                  padding: const EdgeInsets.fromLTRB(20, 8, 20, 12),
                  child: Row(
                    children: [
                      const Icon(
                        Icons.settings_rounded,
                        color: Colors.white,
                        size: 20,
                      ),
                      const SizedBox(width: 10),
                      Text(
                        "Settings",
                        style: GoogleFonts.poppins(
                          color: Colors.white,
                          fontSize: 16,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ],
                  ),
                ),
                _divider(),
                _sectionLabel("Playback speed"),
                _chipWrap(
                  _speeds.map((s) {
                    final label = s == s.roundToDouble()
                        ? "${s.toInt()}x"
                        : "${s}x";
                    return _chip(
                      label: label,
                      selected: _speed == s,
                      onTap: () {
                        setState(() => _speed = s);
                        widget.onSpeedChanged(s);
                      },
                    );
                  }).toList(),
                ),
                _divider(),
                _sectionLabel("Quality"),
                _chipWrap(
                  _qualities.map((q) {
                    return _chip(
                      label: q,
                      selected: _quality == q,
                      onTap: () {
                        setState(() => _quality = q);
                        widget.onQualityChanged(q);
                      },
                    );
                  }).toList(),
                ),
                _divider(),
                _sectionLabel("Captions"),
                _chipWrap([
                  _chip(
                    label: "Off",
                    selected: !_captionsOn,
                    onTap: () {
                      setState(() => _captionsOn = false);
                      widget.onCaptionsChanged(false);
                    },
                  ),
                  _chip(
                    label: "English",
                    selected: _captionsOn,
                    onTap: () {
                      setState(() => _captionsOn = true);
                      widget.onCaptionsChanged(true);
                    },
                  ),
                ]),
                _divider(),
                _sectionLabel("Loop video"),
                _chipWrap([
                  _chip(
                    label: "Off",
                    selected: !_looping,
                    onTap: () {
                      setState(() => _looping = false);
                      widget.onLoopingChanged(false);
                    },
                  ),
                  _chip(
                    label: "On",
                    selected: _looping,
                    onTap: () {
                      setState(() => _looping = true);
                      widget.onLoopingChanged(true);
                    },
                  ),
                ]),
                const SizedBox(height: 20),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _divider() =>
      Divider(color: Colors.white.withOpacity(0.08), height: 1, thickness: 1);

  Widget _sectionLabel(String text) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(20, 14, 20, 8),
      child: Text(
        text,
        style: GoogleFonts.poppins(
          color: Colors.white70,
          fontSize: 12,
          fontWeight: FontWeight.w500,
          letterSpacing: 0.4,
        ),
      ),
    );
  }

  Widget _chipWrap(List<Widget> chips) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(14, 0, 14, 12),
      child: Wrap(spacing: 8, runSpacing: 8, children: chips),
    );
  }

  Widget _chip({
    required String label,
    required bool selected,
    required VoidCallback onTap,
  }) {
    return GestureDetector(
      onTap: onTap,
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 200),
        padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
        decoration: BoxDecoration(
          color: selected ? Colors.white : Colors.white.withOpacity(0.08),
          borderRadius: BorderRadius.circular(20),
        ),
        child: Text(
          label,
          style: GoogleFonts.poppins(
            color: selected ? Colors.black : Colors.white,
            fontSize: 12,
            fontWeight: selected ? FontWeight.w600 : FontWeight.w500,
          ),
        ),
      ),
    );
  }
}
