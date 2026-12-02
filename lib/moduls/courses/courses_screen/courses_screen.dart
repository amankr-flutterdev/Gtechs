import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:google_fonts/google_fonts.dart';

import '../../course_details/course_details_binding/course_details_binding.dart';
import '../../course_details/course_details_screen/course_details_screen.dart';
import '../courses_controller/courses_controller.dart';

class CoursesScreen extends GetWidget<CoursesController> {
  const CoursesScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFE3F2FD),

      // ================================================================
      // APP BAR
      // ================================================================
      appBar: AppBar(
        backgroundColor: const Color(0xFFE3F2FD),
        surfaceTintColor: Colors.transparent,
        scrolledUnderElevation: 0,
        elevation: 0,
        shadowColor: Colors.transparent,

        title: Text(
          'All Courses',
          style: GoogleFonts.poppins(
            color: Colors.black,
            fontWeight: FontWeight.bold,
            fontSize: 18,
          ),
        ),

        centerTitle: true,

        actions: [
          IconButton(
            icon: const Icon(Icons.search, color: Colors.black),
            onPressed: () {},
          ),

          IconButton(
            icon: const Icon(Icons.tune_rounded, color: Colors.black),
            onPressed: () {},
          ),
        ],
      ),

      // ================================================================
      // BODY
      // ================================================================
      body: Column(
        children: [
          // ============================================================
          // SEARCH
          // ============================================================
          Padding(
            padding: const EdgeInsets.all(16.0),
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 12),
              decoration: BoxDecoration(
                color: const Color(0xFFF1F5F9),
                borderRadius: BorderRadius.circular(12),
              ),

              child: TextField(
                decoration: InputDecoration(
                  hintText: 'Search for courses...',
                  hintStyle: GoogleFonts.poppins(
                    color: const Color(0xFF94A3B8),
                    fontSize: 14,
                  ),

                  prefixIcon: const Icon(
                    Icons.search,
                    color: Color(0xFF94A3B8),
                  ),

                  border: InputBorder.none,

                  contentPadding: const EdgeInsets.symmetric(vertical: 12),
                ),
              ),
            ),
          ),

          // ============================================================
          // CATEGORIES
          // ============================================================
          SizedBox(
            height: 38,

            child: ListView.builder(
              scrollDirection: Axis.horizontal,

              padding: const EdgeInsets.symmetric(horizontal: 16),

              itemCount: controller.categories.length,

              itemBuilder: (context, index) {
                final catName = controller.categories[index];

                return Obx(() {
                  final isSelected =
                      controller.selectedCategory.value == catName;

                  return GestureDetector(
                    onTap: () => controller.changeCategory(catName),

                    child: AnimatedContainer(
                      duration: const Duration(milliseconds: 250),

                      margin: const EdgeInsets.only(right: 8),

                      padding: const EdgeInsets.symmetric(
                        horizontal: 16,
                        vertical: 8,
                      ),

                      decoration: BoxDecoration(
                        color: isSelected
                            ? const Color(0xFF0052CC)
                            : Colors.white,

                        borderRadius: BorderRadius.circular(20),

                        border: Border.all(
                          color: isSelected
                              ? const Color(0xFF0052CC)
                              : const Color(0xFFE2E8F0),
                        ),
                      ),

                      child: Text(
                        catName,

                        style: GoogleFonts.poppins(
                          fontSize: 12,
                          fontWeight: FontWeight.w600,

                          color: isSelected
                              ? Colors.white
                              : const Color(0xFF64748B),
                        ),
                      ),
                    ),
                  );
                });
              },
            ),
          ),

          // ============================================================
          // FILTER + SORT
          // ============================================================
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 12),

            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,

              children: [
                Row(
                  children: [
                    const Icon(
                      Icons.filter_list,
                      size: 18,
                      color: Color(0xFF1E293B),
                    ),

                    const SizedBox(width: 4),

                    Text(
                      'Filter',
                      style: GoogleFonts.poppins(
                        fontSize: 13,
                        fontWeight: FontWeight.w600,
                        color: const Color(0xFF1E293B),
                      ),
                    ),
                  ],
                ),

                Row(
                  children: [
                    Text(
                      'Sort By: ',
                      style: GoogleFonts.poppins(
                        fontSize: 12,
                        color: const Color(0xFF64748B),
                      ),
                    ),

                    Text(
                      'Popular',
                      style: GoogleFonts.poppins(
                        fontSize: 12,
                        fontWeight: FontWeight.bold,
                        color: const Color(0xFF1E293B),
                      ),
                    ),

                    const Icon(
                      Icons.keyboard_arrow_down,
                      size: 16,
                      color: Color(0xFF1E293B),
                    ),
                  ],
                ),
              ],
            ),
          ),

          // ============================================================
          // COURSES LIST
          // ============================================================
          Expanded(
            child: Obx(() {
              final courses = controller.filteredCourses;

              if (courses.isEmpty) {
                return Center(
                  child: Text(
                    'No courses available in this category.',
                    style: GoogleFonts.poppins(
                      color: Colors.grey,
                      fontSize: 14,
                    ),
                  ),
                );
              }

              return ListView.builder(
                padding: const EdgeInsets.symmetric(horizontal: 16),

                itemCount: courses.length,

                itemBuilder: (context, index) {
                  final course = courses[index];

                  return Material(
                    color: Colors.transparent,

                    child: InkWell(
                      borderRadius: BorderRadius.circular(16),

                      onTap: () {
                        Get.to(
                          () => const CourseDetailsScreen(),
                          binding: CourseDetailsBinding(),
                          arguments: course,
                        );
                      },

                      child: Container(
                        margin: const EdgeInsets.only(bottom: 12),

                        padding: const EdgeInsets.all(10),

                        decoration: BoxDecoration(
                          color: Colors.white,

                          borderRadius: BorderRadius.circular(16),

                          boxShadow: [
                            BoxShadow(
                              color: Colors.black.withOpacity(0.02),

                              blurRadius: 8,

                              offset: const Offset(0, 2),
                            ),
                          ],
                        ),

                        child: Row(
                          crossAxisAlignment: CrossAxisAlignment.start,

                          children: [
                            // ==================================================
                            // COURSE IMAGE
                            // ==================================================
                            Container(
                              width: 110,
                              height: 85,

                              clipBehavior: Clip.antiAlias,

                              decoration: BoxDecoration(
                                color: Color(
                                  course['imageColor'] ?? 0xFF000000,
                                ),

                                borderRadius: BorderRadius.circular(12),
                              ),

                              child: Stack(
                                fit: StackFit.expand,

                                children: [
                                  // ------------------------------------------
                                  // COURSE-SPECIFIC IMAGE
                                  // ------------------------------------------
                                  if (course['image'] != null &&
                                      course['image'].toString().isNotEmpty)
                                    Image.asset(
                                      course['image'],
                                      fit: BoxFit.cover,

                                      errorBuilder:
                                          (context, error, stackTrace) {
                                            return Container(
                                              color: Color(
                                                course['imageColor'] ??
                                                    0xFF000000,
                                              ),

                                              child: const Center(
                                                child: Icon(
                                                  Icons
                                                      .play_circle_fill_rounded,
                                                  color: Colors.white,
                                                  size: 28,
                                                ),
                                              ),
                                            );
                                          },
                                    ),

                                  // ------------------------------------------
                                  // DARK OVERLAY
                                  // ------------------------------------------
                                  Container(
                                    color: Colors.black.withOpacity(0.15),
                                  ),

                                  // ------------------------------------------
                                  // TAG
                                  // ------------------------------------------
                                  Positioned(
                                    top: 6,
                                    left: 6,

                                    child: Container(
                                      padding: const EdgeInsets.symmetric(
                                        horizontal: 6,
                                        vertical: 2,
                                      ),

                                      decoration: BoxDecoration(
                                        color: Color(
                                          course['tagColor'] ?? 0xFF0052CC,
                                        ),

                                        borderRadius: BorderRadius.circular(4),
                                      ),

                                      child: Text(
                                        course['tag']?.toString() ?? 'COURSE',

                                        style: GoogleFonts.poppins(
                                          fontSize: 7,
                                          fontWeight: FontWeight.bold,
                                          color: Colors.white,
                                        ),
                                      ),
                                    ),
                                  ),

                                  // ------------------------------------------
                                  // PLAY ICON
                                  // ------------------------------------------
                                  Center(
                                    child: Container(
                                      width: 34,
                                      height: 34,

                                      decoration: BoxDecoration(
                                        color: Colors.black.withOpacity(0.35),
                                        shape: BoxShape.circle,
                                      ),

                                      child: const Icon(
                                        Icons.play_arrow_rounded,
                                        color: Colors.white,
                                        size: 24,
                                      ),
                                    ),
                                  ),
                                ],
                              ),
                            ),

                            const SizedBox(width: 12),

                            // ==================================================
                            // COURSE INFORMATION
                            // ==================================================
                            Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,

                                children: [
                                  // --------------------------------------------
                                  // TITLE
                                  // --------------------------------------------
                                  Text(
                                    course['title']?.toString() ?? 'Course',

                                    maxLines: 2,

                                    overflow: TextOverflow.ellipsis,

                                    style: GoogleFonts.poppins(
                                      fontSize: 13,
                                      fontWeight: FontWeight.bold,
                                      color: const Color(0xFF1E293B),
                                    ),
                                  ),

                                  const SizedBox(height: 4),

                                  // --------------------------------------------
                                  // INSTRUCTOR
                                  // --------------------------------------------
                                  Row(
                                    children: [
                                      const Icon(
                                        Icons.account_circle,
                                        size: 14,
                                        color: Colors.grey,
                                      ),

                                      const SizedBox(width: 4),

                                      Expanded(
                                        child: Text(
                                          course['instructor']?.toString() ??
                                              'G Tech Academy',

                                          maxLines: 1,

                                          overflow: TextOverflow.ellipsis,

                                          style: GoogleFonts.poppins(
                                            fontSize: 11,
                                            color: const Color(0xFF64748B),
                                          ),
                                        ),
                                      ),
                                    ],
                                  ),

                                  const SizedBox(height: 6),

                                  // --------------------------------------------
                                  // RATING + DURATION
                                  // --------------------------------------------
                                  Row(
                                    children: [
                                      const Icon(
                                        Icons.star,
                                        color: Colors.amber,
                                        size: 14,
                                      ),

                                      const SizedBox(width: 2),

                                      Text(
                                        "${course['rating'] ?? '0'} (${course['reviews'] ?? '0'})",

                                        style: GoogleFonts.poppins(
                                          fontSize: 10,
                                          fontWeight: FontWeight.bold,
                                          color: const Color(0xFF1E293B),
                                        ),
                                      ),

                                      const SizedBox(width: 8),

                                      const Icon(
                                        Icons.access_time,
                                        color: Colors.grey,
                                        size: 12,
                                      ),

                                      const SizedBox(width: 2),

                                      Expanded(
                                        child: Text(
                                          course['duration']?.toString() ??
                                              '0h 00m',

                                          maxLines: 1,

                                          overflow: TextOverflow.ellipsis,

                                          style: GoogleFonts.poppins(
                                            fontSize: 10,
                                            color: const Color(0xFF64748B),
                                          ),
                                        ),
                                      ),
                                    ],
                                  ),

                                  const SizedBox(height: 6),

                                  // --------------------------------------------
                                  // PRICE
                                  // --------------------------------------------
                                  Row(
                                    mainAxisAlignment: MainAxisAlignment.end,

                                    children: [
                                      Text(
                                        course['price']?.toString() ?? '₹0',

                                        style: GoogleFonts.poppins(
                                          fontSize: 13,
                                          fontWeight: FontWeight.bold,
                                          color: const Color(0xFF1E293B),
                                        ),
                                      ),

                                      if (course['oldPrice'] != null &&
                                          course['oldPrice']
                                              .toString()
                                              .isNotEmpty) ...[
                                        const SizedBox(width: 4),

                                        Text(
                                          course['oldPrice'].toString(),

                                          style: GoogleFonts.poppins(
                                            fontSize: 10,
                                            color: const Color(0xFF94A3B8),
                                            decoration:
                                                TextDecoration.lineThrough,
                                          ),
                                        ),
                                      ],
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
                },
              );
            }),
          ),
        ],
      ),
    );
  }
}
