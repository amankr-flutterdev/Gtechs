import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:carousel_slider/carousel_slider.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../home_controller/home_controller.dart';

class HomeScreen extends GetView<HomeController> {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFE3F2FD),

      // ================================================================
      // DRAWER (LEFT side se slide hoke aayega)
      // ================================================================
      drawer: const _HomeDrawer(),

      appBar: AppBar(
        backgroundColor: const Color(0xFFE3F2FD),
        surfaceTintColor: Colors.transparent,
        scrolledUnderElevation: 0,
        elevation: 0,
        centerTitle: true,

        // ============================================================
        // MENU ICON — LEFT SIDE (opens left drawer)
        // ============================================================
        leading: Builder(
          builder: (context) {
            return IconButton(
              icon: const Icon(Icons.menu, color: Colors.black, size: 28),
              onPressed: () {
                Scaffold.of(context).openDrawer();
              },
            );
          },
        ),

        title: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            RichText(
              text: TextSpan(
                style: GoogleFonts.poppins(
                  fontWeight: FontWeight.w600,
                  fontSize: 24,
                  letterSpacing: -0.5,
                ),
                children: [
                  TextSpan(
                    text: 'G',
                    style: GoogleFonts.poppins(color: const Color(0xff2563EB)),
                  ),
                  TextSpan(
                    text: 'Techs',
                    style: GoogleFonts.poppins(color: Colors.black),
                  ),
                ],
              ),
            ),
            Text(
              'ACADEMY',
              style: GoogleFonts.poppins(
                fontWeight: FontWeight.w700,
                fontSize: 9,
                color: const Color(0xFF0046BF),
                letterSpacing: 4,
              ),
            ),
          ],
        ),

        // ============================================================
        // ACTIONS — SIRF NOTIFICATION (menu icon hata diya)
        // ============================================================
        actions: [
          Stack(
            alignment: Alignment.center,
            children: [
              IconButton(
                icon: const Icon(
                  Icons.notifications_none_outlined,
                  color: Colors.black,
                  size: 28,
                ),
                onPressed: () {
                  Get.to(
                    () => const NotificationScreen(),
                    transition: Transition.rightToLeft,
                    duration: const Duration(milliseconds: 300),
                  );
                },
              ),

              Positioned(
                top: 12,
                right: 10,
                child: Container(
                  padding: const EdgeInsets.all(3),
                  decoration: const BoxDecoration(
                    color: Color(0xFFFF3B30),
                    shape: BoxShape.circle,
                  ),
                  child: Text(
                    '1',
                    style: GoogleFonts.poppins(
                      color: Colors.white,
                      fontSize: 8,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
              ),
            ],
          ),

          const SizedBox(width: 8),
        ],
      ),

      // ================================================================
      // BODY
      // ================================================================
      body: SingleChildScrollView(
        physics: const BouncingScrollPhysics(),

        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // =========================================================
            // SEARCH
            // =========================================================
            Padding(
              padding: const EdgeInsets.all(16),
              child: Container(
                padding: const EdgeInsets.symmetric(horizontal: 16),
                decoration: BoxDecoration(
                  color: const Color(0xFFF5F7FA),
                  borderRadius: BorderRadius.circular(10),
                  border: Border.all(color: const Color(0xFFE2E8F0)),
                ),
                child: TextField(
                  decoration: InputDecoration(
                    icon: const Icon(
                      Icons.search,
                      color: Color(0xFF94A3B8),
                      size: 22,
                    ),
                    hintText: 'Search for courses, topics...',
                    hintStyle: GoogleFonts.poppins(
                      color: const Color(0xFF94A3B8),
                      fontSize: 14,
                    ),
                    border: InputBorder.none,
                  ),
                ),
              ),
            ),

            // =========================================================
            // BANNER
            // =========================================================
            CarouselSlider(
              options: CarouselOptions(
                height: 230,
                viewportFraction: 0.94,
                enlargeCenterPage: true,
                autoPlay: true,
                onPageChanged: (index, reason) {
                  controller.changeBannerIndex(index);
                },
              ),

              items: controller.bannerData.map((data) {
                return Container(
                  width: double.infinity,

                  decoration: BoxDecoration(
                    gradient: const LinearGradient(
                      colors: [Color(0xFF034BBF), Color(0xFF0D5EFF)],
                      begin: Alignment.centerLeft,
                      end: Alignment.centerRight,
                    ),
                    borderRadius: BorderRadius.circular(16),
                  ),

                  child: Stack(
                    children: [
                      Positioned(
                        right: 0,
                        bottom: 0,
                        top: 9,
                        child: FractionallySizedBox(
                          heightFactor: 1.0,
                          child: Image.asset(
                            'assets/image/welcome.png',
                            fit: BoxFit.contain,
                            errorBuilder: (c, e, s) {
                              return const SizedBox();
                            },
                          ),
                        ),
                      ),

                      Padding(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 20,
                          vertical: 16,
                        ),

                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          mainAxisAlignment: MainAxisAlignment.center,

                          children: [
                            Text(
                              data['title']!,
                              style: GoogleFonts.poppins(
                                color: Colors.white,
                                fontSize: 20,
                                fontWeight: FontWeight.w700,
                                height: 1.25,
                              ),
                            ),

                            const SizedBox(height: 8),

                            Text(
                              data['subtitle']!,
                              style: GoogleFonts.poppins(
                                color: Colors.white,
                                fontSize: 13,
                                fontWeight: FontWeight.w500,
                              ),
                            ),

                            const SizedBox(height: 20),

                            InkWell(
                              onTap: () {},

                              borderRadius: BorderRadius.circular(10),

                              child: Container(
                                padding: const EdgeInsets.symmetric(
                                  horizontal: 16,
                                  vertical: 12,
                                ),

                                decoration: BoxDecoration(
                                  color: const Color(0xFF0055FF),
                                  borderRadius: BorderRadius.circular(10),
                                ),

                                child: Row(
                                  mainAxisSize: MainAxisSize.min,

                                  children: [
                                    Text(
                                      data['buttonText']!,
                                      style: GoogleFonts.poppins(
                                        color: Colors.white,
                                        fontSize: 12,
                                        fontWeight: FontWeight.w600,
                                      ),
                                    ),

                                    const SizedBox(width: 8),

                                    const Icon(
                                      Icons.arrow_circle_right,
                                      color: Colors.white,
                                      size: 18,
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
              }).toList(),
            ),

            const SizedBox(height: 8),

            Obx(
              () => Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: controller.bannerData.asMap().entries.map((entry) {
                  final isActive =
                      controller.currentBannerIndex.value == entry.key;

                  return Container(
                    width: isActive ? 16 : 8,
                    height: 5,
                    margin: const EdgeInsets.symmetric(horizontal: 3),

                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(3),

                      color: isActive
                          ? const Color(0xFF0052CC)
                          : const Color(0xFFCBD5E1),
                    ),
                  );
                }).toList(),
              ),
            ),

            const SizedBox(height: 18),

            // =========================================================
            // CONTINUE LEARNING
            // =========================================================
            _buildSectionHeader('Continue Learning', () {
              Get.to(() => const ContinueLearningScreen());
            }),

            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),

              child: Container(
                padding: const EdgeInsets.all(12),

                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(12),
                  border: Border.all(color: const Color(0xFFE2E8F0)),
                ),

                child: Row(
                  children: [
                    Container(
                      height: 64,
                      width: 80,

                      decoration: BoxDecoration(
                        color: const Color(0xFF040A1A),
                        borderRadius: BorderRadius.circular(8),
                      ),

                      child: const Center(
                        child: Icon(
                          Icons.polyline_outlined,
                          color: Colors.cyan,
                          size: 32,
                        ),
                      ),
                    ),

                    const SizedBox(width: 14),

                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            'React.js - Complete Guide from Beginner to Advanced',
                            maxLines: 2,
                            overflow: TextOverflow.ellipsis,

                            style: GoogleFonts.poppins(
                              fontWeight: FontWeight.bold,
                              fontSize: 13,
                              color: const Color(0xFF1E293B),
                            ),
                          ),

                          const SizedBox(height: 6),

                          Text(
                            '45% Completed',
                            style: GoogleFonts.poppins(
                              color: const Color(0xFF64748B),
                              fontSize: 11,
                            ),
                          ),

                          const SizedBox(height: 6),

                          ClipRRect(
                            borderRadius: BorderRadius.circular(4),

                            child: const LinearProgressIndicator(
                              value: 0.45,
                              minHeight: 4,
                              backgroundColor: Color(0xFFE2E8F0),
                              valueColor: AlwaysStoppedAnimation(
                                Color(0xFF0052CC),
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),

                    const SizedBox(width: 8),

                    const Icon(
                      Icons.play_circle_filled_rounded,
                      color: Color(0xFF0052CC),
                      size: 32,
                    ),
                  ],
                ),
              ),
            ),

            const SizedBox(height: 14),

            // =========================================================
            // CATEGORIES
            // =========================================================
            _buildSectionHeader('Categories', () {
              Get.to(() => const CategoriesGridScreen());
            }),

            const SizedBox(height: 8),

            SizedBox(
              height: 100,

              child: ListView(
                scrollDirection: Axis.horizontal,
                padding: const EdgeInsets.only(left: 20),
                physics: const BouncingScrollPhysics(),

                children: [
                  _buildCategoryItem(
                    Icons.credit_card,
                    'Development',
                    const Color(0xFF0052CC),
                  ),

                  _buildCategoryItem(
                    Icons.edit_calendar_outlined,
                    'Design',
                    const Color(0xFFFF9500),
                  ),

                  _buildCategoryItem(
                    Icons.psychology_outlined,
                    'Data Science',
                    const Color(0xFF5856D6),
                  ),

                  _buildCategoryItem(
                    Icons.all_inclusive,
                    'Cyber Security',
                    const Color(0xFF00C7BE),
                  ),

                  _buildCategoryItem(
                    Icons.lock_outline,
                    'Marketing',
                    const Color(0xFF34C759),
                  ),
                ],
              ),
            ),

            const SizedBox(height: 18),

            // =========================================================
            // POPULAR COURSES
            // =========================================================
            _buildSectionHeader('Popular Courses', () {
              Get.to(() => const PopularCoursesScreen());
            }),

            const SizedBox(height: 10),

            SizedBox(
              height: 235,

              child: ListView.builder(
                scrollDirection: Axis.horizontal,

                physics: const BouncingScrollPhysics(),

                padding: const EdgeInsets.symmetric(horizontal: 16),

                itemCount: popularCourses.length,

                itemBuilder: (context, index) {
                  final course = popularCourses[index];

                  return Padding(
                    padding: const EdgeInsets.only(right: 12),

                    child: _buildPopularCourseCard(course),
                  );
                },
              ),
            ),

            const SizedBox(height: 25),
          ],
        ),
      ),
    );
  }

  // ===============================================================
  // SECTION HEADER
  // ===============================================================

  Widget _buildSectionHeader(String title, VoidCallback onViewAllTap) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16),

      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,

        children: [
          Text(
            title,
            style: GoogleFonts.poppins(
              fontSize: 16,
              fontWeight: FontWeight.bold,
              color: const Color(0xFF1E293B),
            ),
          ),

          GestureDetector(
            onTap: onViewAllTap,

            child: Text(
              'View All >',
              style: GoogleFonts.poppins(
                color: const Color(0xFF0052CC),
                fontSize: 12,
                fontWeight: FontWeight.bold,
              ),
            ),
          ),
        ],
      ),
    );
  }

  // ===============================================================
  // CATEGORY
  // ===============================================================

  Widget _buildCategoryItem(IconData icon, String label, Color color) {
    return Padding(
      padding: const EdgeInsets.only(right: 14),

      child: Column(
        children: [
          Container(
            height: 56,
            width: 56,

            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(10),
              border: Border.all(color: const Color(0xFFE2E8F0)),
            ),

            child: Center(child: Icon(icon, color: color, size: 26)),
          ),

          const SizedBox(height: 6),

          Text(
            label,
            style: GoogleFonts.poppins(
              fontSize: 10,
              fontWeight: FontWeight.w500,
              color: const Color(0xFF64748B),
            ),
          ),
        ],
      ),
    );
  }

  // ===============================================================
  // POPULAR COURSE CARD
  // ===============================================================

  Widget _buildPopularCourseCard(Map<String, dynamic> course) {
    return GestureDetector(
      onTap: () {
        Get.to(() => CourseDetailScreen(course: course));
      },

      child: Container(
        width: 245,

        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(16),

          border: Border.all(color: const Color(0xFFE2E8F0)),

          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.04),
              blurRadius: 8,
              offset: const Offset(0, 3),
            ),
          ],
        ),

        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,

          children: [
            Container(
              height: 95,
              width: double.infinity,

              decoration: BoxDecoration(
                color: course['color'],
                borderRadius: const BorderRadius.vertical(
                  top: Radius.circular(16),
                ),
              ),

              child: Stack(
                children: [
                  Positioned(
                    right: 14,
                    top: 12,

                    child: Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 7,
                        vertical: 4,
                      ),

                      decoration: BoxDecoration(
                        color: course['tagColor'],
                        borderRadius: BorderRadius.circular(6),
                      ),

                      child: Text(
                        course['tag'],
                        style: GoogleFonts.poppins(
                          fontSize: 8,
                          fontWeight: FontWeight.w800,
                          color: Colors.white,
                        ),
                      ),
                    ),
                  ),

                  Center(
                    child: Icon(course['icon'], color: Colors.white, size: 45),
                  ),
                ],
              ),
            ),

            Padding(
              padding: const EdgeInsets.all(11),

              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,

                children: [
                  Text(
                    course['title'],
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,

                    style: GoogleFonts.poppins(
                      fontSize: 13,
                      fontWeight: FontWeight.w700,
                      color: const Color(0xFF1E293B),
                    ),
                  ),

                  const SizedBox(height: 3),

                  Text(
                    course['details'],
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,

                    style: GoogleFonts.poppins(
                      fontSize: 9.5,
                      color: const Color(0xFF64748B),
                    ),
                  ),

                  const SizedBox(height: 7),

                  Row(
                    children: [
                      const Icon(
                        Icons.star_rounded,
                        color: Colors.amber,
                        size: 15,
                      ),

                      const SizedBox(width: 3),

                      Text(
                        course['rating'],
                        style: GoogleFonts.poppins(
                          fontSize: 10,
                          fontWeight: FontWeight.w600,
                        ),
                      ),

                      const SizedBox(width: 5),

                      Text(
                        '• ${course['students']} students',
                        style: GoogleFonts.poppins(
                          fontSize: 9,
                          color: const Color(0xFF64748B),
                        ),
                      ),
                    ],
                  ),

                  const SizedBox(height: 7),

                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,

                    children: [
                      Text(
                        course['price'],
                        style: GoogleFonts.poppins(
                          fontSize: 15,
                          fontWeight: FontWeight.w800,
                          color: const Color(0xFF0052CC),
                        ),
                      ),

                      Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 9,
                          vertical: 5,
                        ),

                        decoration: BoxDecoration(
                          color: const Color(0xFFEAF2FF),
                          borderRadius: BorderRadius.circular(7),
                        ),

                        child: Text(
                          'View',
                          style: GoogleFonts.poppins(
                            fontSize: 9,
                            fontWeight: FontWeight.w700,
                            color: const Color(0xFF0052CC),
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
    );
  }
}

// ===================================================================
// HOME DRAWER (LEFT SIDE)
// ===================================================================

class _HomeDrawer extends StatefulWidget {
  const _HomeDrawer();

  @override
  State<_HomeDrawer> createState() => _HomeDrawerState();
}

class _HomeDrawerState extends State<_HomeDrawer> {
  String userName = 'Welcome';

  @override
  void initState() {
    super.initState();
    _loadUserName();
  }

  // ================================================================
  // LOAD USER NAME
  // ================================================================

  Future<void> _loadUserName() async {
    final prefs = await SharedPreferences.getInstance();

    final name =
        prefs.getString('user_name') ??
        prefs.getString('name') ??
        prefs.getString('full_name') ??
        prefs.getString('username') ??
        '';

    if (mounted && name.trim().isNotEmpty) {
      setState(() {
        userName = name.trim();
      });
    }
  }

  // ================================================================
  // DRAWER ITEM
  // ================================================================

  Widget _drawerItem({
    required IconData icon,
    required String title,
    required VoidCallback onTap,
    bool isLogout = false,
  }) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 2),

      child: Material(
        color: Colors.transparent,

        child: InkWell(
          borderRadius: BorderRadius.circular(12),

          onTap: onTap,

          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 13),

            child: Row(
              children: [
                Container(
                  height: 38,
                  width: 38,

                  decoration: BoxDecoration(
                    color: isLogout
                        ? const Color(0xFFFFF1F2)
                        : const Color(0xFFEAF2FF),
                    borderRadius: BorderRadius.circular(10),
                  ),

                  child: Icon(
                    icon,
                    size: 20,
                    color: isLogout
                        ? const Color(0xFFE11D48)
                        : const Color(0xFF0052CC),
                  ),
                ),

                const SizedBox(width: 13),

                Expanded(
                  child: Text(
                    title,
                    style: GoogleFonts.poppins(
                      fontSize: 13,
                      fontWeight: FontWeight.w600,
                      color: isLogout
                          ? const Color(0xFFE11D48)
                          : const Color(0xFF1E293B),
                    ),
                  ),
                ),

                Icon(
                  Icons.chevron_right_rounded,
                  size: 20,
                  color: isLogout
                      ? const Color(0xFFFDA4AF)
                      : const Color(0xFF94A3B8),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final width = MediaQuery.of(context).size.width;

    return Drawer(
      width: width * 0.70,

      backgroundColor: const Color(0xFFF8FAFC),

      elevation: 12,

      // LEFT-side drawer ke liye RIGHT corners rounded
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.only(
          topRight: Radius.circular(22),
          bottomRight: Radius.circular(22),
        ),
      ),

      child: SafeArea(
        child: Column(
          children: [
            // ========================================================
            // USER HEADER
            // ========================================================
            Container(
              width: double.infinity,

              margin: const EdgeInsets.fromLTRB(12, 10, 12, 12),

              padding: const EdgeInsets.all(16),

              decoration: BoxDecoration(
                gradient: const LinearGradient(
                  colors: [Color(0xFF034BBF), Color(0xFF0D5EFF)],
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                ),

                borderRadius: BorderRadius.circular(16),

                boxShadow: [
                  BoxShadow(
                    color: const Color(0xFF0052CC).withOpacity(0.18),
                    blurRadius: 12,
                    offset: const Offset(0, 5),
                  ),
                ],
              ),

              child: Row(
                children: [
                  Container(
                    height: 48,
                    width: 48,

                    decoration: BoxDecoration(
                      color: Colors.white.withOpacity(0.18),
                      shape: BoxShape.circle,
                      border: Border.all(color: Colors.white.withOpacity(0.35)),
                    ),

                    child: const Icon(
                      Icons.person_rounded,
                      color: Colors.white,
                      size: 27,
                    ),
                  ),

                  const SizedBox(width: 11),

                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,

                      children: [
                        Text(
                          'Hello 👋',
                          style: GoogleFonts.poppins(
                            color: Colors.white70,
                            fontSize: 10,
                            fontWeight: FontWeight.w500,
                          ),
                        ),

                        const SizedBox(height: 2),

                        Text(
                          userName,
                          maxLines: 2,
                          overflow: TextOverflow.ellipsis,
                          style: GoogleFonts.poppins(
                            color: Colors.white,
                            fontSize: 14,
                            fontWeight: FontWeight.w700,
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),

            // ========================================================
            // MENU TITLE
            // ========================================================
            Padding(
              padding: const EdgeInsets.fromLTRB(20, 2, 20, 7),

              child: Align(
                alignment: Alignment.centerLeft,

                child: Text(
                  'MENU',
                  style: GoogleFonts.poppins(
                    fontSize: 10,
                    fontWeight: FontWeight.w700,
                    color: const Color(0xFF94A3B8),
                    letterSpacing: 1,
                  ),
                ),
              ),
            ),

            // ========================================================
            // MENU ITEMS
            // ========================================================
            Expanded(
              child: SingleChildScrollView(
                physics: const BouncingScrollPhysics(),

                child: Column(
                  children: [
                    _drawerItem(
                      icon: Icons.home_rounded,
                      title: 'Home',
                      onTap: () {
                        Navigator.of(context).pop();
                      },
                    ),

                    _drawerItem(
                      icon: Icons.menu_book_rounded,
                      title: 'Courses',
                      onTap: () {
                        Navigator.of(context).pop();

                        Get.to(
                          () => const PopularCoursesScreen(),
                          transition: Transition.rightToLeft,
                          duration: const Duration(milliseconds: 300),
                        );
                      },
                    ),

                    _drawerItem(
                      icon: Icons.settings_rounded,
                      title: 'Settings',
                      onTap: () {
                        Navigator.of(context).pop();

                        Get.to(
                          () => const SettingsScreen(),
                          transition: Transition.rightToLeft,
                          duration: const Duration(milliseconds: 300),
                        );
                      },
                    ),

                    _drawerItem(
                      icon: Icons.star_rate_rounded,
                      title: 'Rate',
                      onTap: () {
                        Navigator.of(context).pop();

                        Get.snackbar(
                          'Rate GTechs Academy',
                          'Thank you for supporting us!',
                          snackPosition: SnackPosition.BOTTOM,
                          margin: const EdgeInsets.all(12),
                        );
                      },
                    ),

                    _drawerItem(
                      icon: Icons.share_rounded,
                      title: 'Share',
                      onTap: () {
                        Navigator.of(context).pop();

                        Get.snackbar(
                          'Share',
                          'Share option selected',
                          snackPosition: SnackPosition.BOTTOM,
                          margin: const EdgeInsets.all(12),
                        );
                      },
                    ),

                    _drawerItem(
                      icon: Icons.card_giftcard_rounded,
                      title: 'Refer & Earn',
                      onTap: () {
                        Navigator.of(context).pop();

                        Get.to(
                          () => const ReferEarnScreen(),
                          transition: Transition.rightToLeft,
                          duration: const Duration(milliseconds: 300),
                        );
                      },
                    ),
                  ],
                ),
              ),
            ),

            // ========================================================
            // DIVIDER
            // ========================================================
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 18),

              child: Divider(color: const Color(0xFFE2E8F0), height: 1),
            ),

            const SizedBox(height: 6),

            // ========================================================
            // LOGOUT
            // ========================================================
            _drawerItem(
              icon: Icons.logout_rounded,
              title: 'Logout',
              isLogout: true,
              onTap: () {
                _showLogoutDialog(context);
              },
            ),

            const SizedBox(height: 8),
          ],
        ),
      ),
    );
  }

  // ================================================================
  // LOGOUT DIALOG
  // ================================================================

  void _showLogoutDialog(BuildContext context) {
    showDialog(
      context: context,

      builder: (dialogContext) {
        return AlertDialog(
          backgroundColor: Colors.white,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(18),
          ),

          title: Text(
            'Logout',
            style: GoogleFonts.poppins(
              fontSize: 18,
              fontWeight: FontWeight.bold,
            ),
          ),

          content: Text(
            'Are you sure you want to logout?',
            style: GoogleFonts.poppins(
              fontSize: 13,
              color: const Color(0xFF64748B),
            ),
          ),

          actions: [
            TextButton(
              onPressed: () {
                Navigator.of(dialogContext).pop();
              },

              child: Text(
                'Cancel',
                style: GoogleFonts.poppins(
                  color: const Color(0xFF64748B),
                  fontWeight: FontWeight.w600,
                ),
              ),
            ),

            ElevatedButton(
              onPressed: () async {
                Navigator.of(dialogContext).pop();
                Navigator.of(context).pop();

                final prefs = await SharedPreferences.getInstance();

                await prefs.remove('access_token');
                await prefs.remove('token');

                Get.offAll(
                  () => const LoginScreen(),
                  transition: Transition.fadeIn,
                );
              },

              style: ElevatedButton.styleFrom(
                backgroundColor: const Color(0xFFE11D48),
                foregroundColor: Colors.white,
                elevation: 0,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(9),
                ),
              ),

              child: Text(
                'Logout',
                style: GoogleFonts.poppins(
                  fontWeight: FontWeight.w600,
                  fontSize: 12,
                ),
              ),
            ),
          ],
        );
      },
    );
  }
}

// ===================================================================
// NOTIFICATION SCREEN
// ===================================================================

class NotificationScreen extends StatelessWidget {
  const NotificationScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFE3F2FD),

      appBar: AppBar(
        backgroundColor: const Color(0xFFE3F2FD),
        surfaceTintColor: Colors.transparent,
        elevation: 0,

        leading: IconButton(
          onPressed: () => Get.back(),

          icon: const Icon(
            Icons.arrow_back_ios_new_rounded,
            color: Colors.black,
            size: 20,
          ),
        ),

        title: Text(
          'Notifications',
          style: GoogleFonts.poppins(
            color: Colors.black,
            fontWeight: FontWeight.bold,
            fontSize: 19,
          ),
        ),

        actions: [
          TextButton(
            onPressed: () {},

            child: Text(
              'Clear',
              style: GoogleFonts.poppins(
                color: const Color(0xFF0052CC),
                fontSize: 11,
                fontWeight: FontWeight.w600,
              ),
            ),
          ),

          const SizedBox(width: 5),
        ],
      ),

      body: ListView(
        physics: const BouncingScrollPhysics(),

        padding: const EdgeInsets.all(16),

        children: [
          _notificationCard(
            icon: Icons.local_offer_rounded,
            title: 'Special Course Offer',
            message: 'Get up to 50% off on selected courses today.',
            time: '2 hours ago',
            isUnread: true,
          ),

          _notificationCard(
            icon: Icons.play_circle_fill_rounded,
            title: 'Continue Learning',
            message: 'You have unfinished lessons waiting for you.',
            time: 'Yesterday',
            isUnread: false,
          ),

          _notificationCard(
            icon: Icons.school_rounded,
            title: 'New Course Available',
            message: 'Check out our latest learning content.',
            time: '2 days ago',
            isUnread: false,
          ),
        ],
      ),
    );
  }

  Widget _notificationCard({
    required IconData icon,
    required String title,
    required String message,
    required String time,
    required bool isUnread,
  }) {
    return Container(
      margin: const EdgeInsets.only(bottom: 12),

      padding: const EdgeInsets.all(14),

      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(15),
        border: Border.all(color: const Color(0xFFE2E8F0)),
      ),

      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,

        children: [
          Container(
            height: 44,
            width: 44,

            decoration: BoxDecoration(
              color: const Color(0xFFEAF2FF),
              borderRadius: BorderRadius.circular(12),
            ),

            child: const Icon(
              Icons.notifications_rounded,
              color: Color(0xFF0052CC),
              size: 22,
            ),
          ),

          const SizedBox(width: 12),

          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,

              children: [
                Row(
                  children: [
                    Expanded(
                      child: Text(
                        title,
                        style: GoogleFonts.poppins(
                          fontSize: 13,
                          fontWeight: FontWeight.w700,
                          color: const Color(0xFF1E293B),
                        ),
                      ),
                    ),

                    if (isUnread)
                      Container(
                        height: 8,
                        width: 8,
                        decoration: const BoxDecoration(
                          color: Color(0xFFFF3B30),
                          shape: BoxShape.circle,
                        ),
                      ),
                  ],
                ),

                const SizedBox(height: 5),

                Text(
                  message,
                  style: GoogleFonts.poppins(
                    fontSize: 10.5,
                    color: const Color(0xFF64748B),
                    height: 1.4,
                  ),
                ),

                const SizedBox(height: 7),

                Text(
                  time,
                  style: GoogleFonts.poppins(
                    fontSize: 9,
                    color: const Color(0xFF94A3B8),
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

// ===================================================================
// SETTINGS SCREEN
// ===================================================================

class SettingsScreen extends StatelessWidget {
  const SettingsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFE3F2FD),

      appBar: AppBar(
        backgroundColor: const Color(0xFFE3F2FD),
        elevation: 0,

        iconTheme: const IconThemeData(color: Colors.black),

        title: Text(
          'Settings',
          style: GoogleFonts.poppins(
            color: Colors.black,
            fontSize: 19,
            fontWeight: FontWeight.bold,
          ),
        ),
      ),

      body: ListView(
        padding: const EdgeInsets.all(16),

        children: [
          _settingItem(Icons.person_outline_rounded, 'Profile'),

          _settingItem(Icons.lock_outline_rounded, 'Change Password'),

          _settingItem(
            Icons.notifications_none_rounded,
            'Notification Settings',
          ),

          _settingItem(Icons.info_outline_rounded, 'About App'),
        ],
      ),
    );
  }

  Widget _settingItem(IconData icon, String title) {
    return Container(
      margin: const EdgeInsets.only(bottom: 10),

      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(13),
        border: Border.all(color: const Color(0xFFE2E8F0)),
      ),

      child: ListTile(
        leading: Container(
          height: 40,
          width: 40,

          decoration: BoxDecoration(
            color: const Color(0xFFEAF2FF),
            borderRadius: BorderRadius.circular(10),
          ),

          child: Icon(icon, color: const Color(0xFF0052CC), size: 21),
        ),

        title: Text(
          title,
          style: GoogleFonts.poppins(fontSize: 12, fontWeight: FontWeight.w600),
        ),

        trailing: const Icon(
          Icons.chevron_right_rounded,
          color: Color(0xFF94A3B8),
        ),
      ),
    );
  }
}

// ===================================================================
// REFER & EARN SCREEN
// ===================================================================

class ReferEarnScreen extends StatelessWidget {
  const ReferEarnScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFE3F2FD),

      appBar: AppBar(
        backgroundColor: const Color(0xFFE3F2FD),
        elevation: 0,

        iconTheme: const IconThemeData(color: Colors.black),

        title: Text(
          'Refer & Earn',
          style: GoogleFonts.poppins(
            color: Colors.black,
            fontSize: 19,
            fontWeight: FontWeight.bold,
          ),
        ),
      ),

      body: Padding(
        padding: const EdgeInsets.all(16),

        child: Column(
          children: [
            Container(
              width: double.infinity,

              padding: const EdgeInsets.all(22),

              decoration: BoxDecoration(
                gradient: const LinearGradient(
                  colors: [Color(0xFF034BBF), Color(0xFF0D5EFF)],
                ),

                borderRadius: BorderRadius.circular(20),
              ),

              child: Column(
                children: [
                  const Icon(
                    Icons.card_giftcard_rounded,
                    color: Colors.white,
                    size: 55,
                  ),

                  const SizedBox(height: 12),

                  Text(
                    'Refer Your Friends',
                    style: GoogleFonts.poppins(
                      color: Colors.white,
                      fontSize: 20,
                      fontWeight: FontWeight.bold,
                    ),
                  ),

                  const SizedBox(height: 7),

                  Text(
                    'Invite your friends to learn and earn rewards.',
                    textAlign: TextAlign.center,
                    style: GoogleFonts.poppins(
                      color: Colors.white70,
                      fontSize: 11,
                    ),
                  ),

                  const SizedBox(height: 20),

                  Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 15,
                      vertical: 12,
                    ),

                    decoration: BoxDecoration(
                      color: Colors.white.withOpacity(0.15),
                      borderRadius: BorderRadius.circular(10),
                    ),

                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,

                      children: [
                        Text(
                          'GTX12345',
                          style: GoogleFonts.poppins(
                            color: Colors.white,
                            fontWeight: FontWeight.bold,
                          ),
                        ),

                        const Icon(
                          Icons.copy_rounded,
                          color: Colors.white,
                          size: 19,
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

// ===================================================================
// CATEGORIES GRID SCREEN
// ===================================================================

class CategoriesGridScreen extends StatelessWidget {
  const CategoriesGridScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final List<Map<String, dynamic>> allCategories = [
      {
        'name': 'Development',
        'icon': Icons.developer_board,
        'color': const Color(0xFF0052CC),
      },
      {
        'name': 'Design',
        'icon': Icons.design_services,
        'color': const Color(0xFFFF9500),
      },
      {
        'name': 'Data Science',
        'icon': Icons.data_object,
        'color': const Color(0xFF5856D6),
      },
      {
        'name': 'DevOps',
        'icon': Icons.developer_mode,
        'color': const Color(0xFF00C7BE),
      },
      {
        'name': 'Business',
        'icon': Icons.business_center_outlined,
        'color': const Color(0xFF34C759),
      },
      {'name': 'Marketing', 'icon': Icons.shop, 'color': Colors.pink},
      {'name': 'Finance', 'icon': Icons.account_balance, 'color': Colors.teal},
      {
        'name': 'Photography',
        'icon': Icons.camera_alt_outlined,
        'color': Colors.red,
      },
    ];

    return Scaffold(
      backgroundColor: const Color(0xFFE3F2FD),

      appBar: AppBar(
        title: Text(
          'Categories',
          style: GoogleFonts.poppins(
            color: Colors.black,
            fontWeight: FontWeight.bold,
            fontSize: 18,
          ),
        ),

        backgroundColor: const Color(0xFFE3F2FD),

        elevation: 0,

        iconTheme: const IconThemeData(color: Colors.black),
      ),

      body: Padding(
        padding: const EdgeInsets.all(16),

        child: GridView.builder(
          itemCount: allCategories.length,

          gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: 2,
            crossAxisSpacing: 16,
            mainAxisSpacing: 16,
            childAspectRatio: 1.3,
          ),

          itemBuilder: (context, index) {
            final item = allCategories[index];

            return Container(
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(14),
                border: Border.all(color: const Color(0xFFE2E8F0)),
              ),

              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,

                children: [
                  Icon(item['icon'], color: item['color'], size: 30),

                  const SizedBox(height: 8),

                  Text(
                    item['name'],
                    style: GoogleFonts.poppins(
                      fontWeight: FontWeight.bold,
                      fontSize: 13,
                      color: const Color(0xFF1E293B),
                    ),
                  ),
                ],
              ),
            );
          },
        ),
      ),
    );
  }
}

// ===================================================================
// CONTINUE LEARNING
// ===================================================================

class ContinueLearningScreen extends StatelessWidget {
  const ContinueLearningScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFE3F2FD),

      appBar: AppBar(
        backgroundColor: const Color(0xFFE3F2FD),
        elevation: 0,

        title: Text(
          'My Courses',
          style: GoogleFonts.poppins(fontWeight: FontWeight.bold, fontSize: 20),
        ),
      ),

      body: ListView.builder(
        padding: const EdgeInsets.all(16),

        itemCount: popularCourses.length,

        itemBuilder: (context, index) {
          final course = popularCourses[index];

          return Padding(
            padding: const EdgeInsets.only(bottom: 12),

            child: Container(
              padding: const EdgeInsets.all(12),

              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(14),

                border: Border.all(color: const Color(0xFFE2E8F0)),
              ),

              child: Row(
                children: [
                  Container(
                    height: 70,
                    width: 80,

                    decoration: BoxDecoration(
                      color: course['color'],
                      borderRadius: BorderRadius.circular(10),
                    ),

                    child: Icon(course['icon'], color: Colors.white, size: 32),
                  ),

                  const SizedBox(width: 12),

                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,

                      children: [
                        Text(
                          course['title'],
                          maxLines: 2,
                          overflow: TextOverflow.ellipsis,

                          style: GoogleFonts.poppins(
                            fontWeight: FontWeight.bold,
                            fontSize: 13,
                          ),
                        ),

                        const SizedBox(height: 5),

                        Text(
                          '45% Completed',
                          style: GoogleFonts.poppins(
                            fontSize: 10,
                            color: const Color(0xFF64748B),
                          ),
                        ),

                        const SizedBox(height: 5),

                        ClipRRect(
                          borderRadius: BorderRadius.circular(5),

                          child: const LinearProgressIndicator(
                            value: 0.45,
                            minHeight: 5,
                            backgroundColor: Color(0xFFE2E8F0),
                            valueColor: AlwaysStoppedAnimation(
                              Color(0xFF0052CC),
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          );
        },
      ),
    );
  }
}

// ===================================================================
// POPULAR COURSES
// ===================================================================

class PopularCoursesScreen extends StatelessWidget {
  const PopularCoursesScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFE3F2FD),

      appBar: AppBar(
        backgroundColor: const Color(0xFFE3F2FD),

        elevation: 0,

        iconTheme: const IconThemeData(color: Colors.black),

        title: Text(
          'Popular Courses',
          style: GoogleFonts.poppins(
            fontWeight: FontWeight.bold,
            fontSize: 20,
            color: Colors.black,
          ),
        ),
      ),

      body: ListView.builder(
        padding: const EdgeInsets.all(16),

        itemCount: popularCourses.length,

        itemBuilder: (context, index) {
          final course = popularCourses[index];

          return Padding(
            padding: const EdgeInsets.only(bottom: 14),

            child: GestureDetector(
              onTap: () {
                Get.to(() => CourseDetailScreen(course: course));
              },

              child: Container(
                padding: const EdgeInsets.all(12),

                decoration: BoxDecoration(
                  color: Colors.white,

                  borderRadius: BorderRadius.circular(16),

                  border: Border.all(color: const Color(0xFFE2E8F0)),

                  boxShadow: [
                    BoxShadow(
                      color: Colors.black.withOpacity(0.04),
                      blurRadius: 8,
                      offset: const Offset(0, 3),
                    ),
                  ],
                ),

                child: Row(
                  children: [
                    Container(
                      height: 105,
                      width: 105,

                      decoration: BoxDecoration(
                        color: course['color'],

                        borderRadius: BorderRadius.circular(12),
                      ),

                      child: Icon(
                        course['icon'],
                        color: Colors.white,
                        size: 45,
                      ),
                    ),

                    const SizedBox(width: 13),

                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,

                        children: [
                          Container(
                            padding: const EdgeInsets.symmetric(
                              horizontal: 7,
                              vertical: 3,
                            ),

                            decoration: BoxDecoration(
                              color: course['tagColor'],
                              borderRadius: BorderRadius.circular(5),
                            ),

                            child: Text(
                              course['tag'],
                              style: GoogleFonts.poppins(
                                color: Colors.white,
                                fontSize: 8,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          ),

                          const SizedBox(height: 6),

                          Text(
                            course['title'],
                            maxLines: 2,
                            overflow: TextOverflow.ellipsis,

                            style: GoogleFonts.poppins(
                              fontSize: 14,
                              fontWeight: FontWeight.w700,
                              color: const Color(0xFF1E293B),
                            ),
                          ),

                          const SizedBox(height: 4),

                          Text(
                            course['details'],
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,

                            style: GoogleFonts.poppins(
                              fontSize: 10,
                              color: const Color(0xFF64748B),
                            ),
                          ),

                          const SizedBox(height: 5),

                          Row(
                            children: [
                              const Icon(
                                Icons.star_rounded,
                                color: Colors.amber,
                                size: 15,
                              ),

                              const SizedBox(width: 3),

                              Text(
                                course['rating'],
                                style: GoogleFonts.poppins(
                                  fontSize: 10,
                                  fontWeight: FontWeight.w600,
                                ),
                              ),

                              const SizedBox(width: 5),

                              Text(
                                '${course['duration']}',
                                style: GoogleFonts.poppins(
                                  fontSize: 9,
                                  color: const Color(0xFF64748B),
                                ),
                              ),
                            ],
                          ),

                          const SizedBox(height: 5),

                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,

                            children: [
                              Text(
                                course['price'],
                                style: GoogleFonts.poppins(
                                  fontSize: 15,
                                  fontWeight: FontWeight.w800,
                                  color: const Color(0xFF0052CC),
                                ),
                              ),

                              Container(
                                padding: const EdgeInsets.symmetric(
                                  horizontal: 9,
                                  vertical: 5,
                                ),

                                decoration: BoxDecoration(
                                  color: const Color(0xFFEAF2FF),
                                  borderRadius: BorderRadius.circular(7),
                                ),

                                child: Text(
                                  'View Details',
                                  style: GoogleFonts.poppins(
                                    fontSize: 8,
                                    fontWeight: FontWeight.bold,
                                    color: const Color(0xFF0052CC),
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
        },
      ),
    );
  }
}

// ===================================================================
// COURSE DETAIL
// ===================================================================

class CourseDetailScreen extends StatelessWidget {
  final Map<String, dynamic> course;

  const CourseDetailScreen({super.key, required this.course});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFE3F2FD),

      appBar: AppBar(
        backgroundColor: const Color(0xFFE3F2FD),

        elevation: 0,

        iconTheme: const IconThemeData(color: Colors.black),

        title: Text(
          'Course Details',
          style: GoogleFonts.poppins(
            color: Colors.black,
            fontWeight: FontWeight.bold,
            fontSize: 18,
          ),
        ),
      ),

      bottomNavigationBar: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(14),

          child: SizedBox(
            height: 52,

            child: ElevatedButton(
              onPressed: () {},

              style: ElevatedButton.styleFrom(
                backgroundColor: const Color(0xFF0052CC),
                foregroundColor: Colors.white,
                elevation: 0,

                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
              ),

              child: Text(
                'Buy Course • ${course['price']}',
                style: GoogleFonts.poppins(
                  fontWeight: FontWeight.w700,
                  fontSize: 14,
                ),
              ),
            ),
          ),
        ),
      ),

      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),

        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,

          children: [
            Container(
              height: 190,
              width: double.infinity,

              decoration: BoxDecoration(
                color: course['color'],
                borderRadius: BorderRadius.circular(18),
              ),

              child: Icon(course['icon'], color: Colors.white, size: 80),
            ),

            const SizedBox(height: 18),

            Text(
              course['title'],
              style: GoogleFonts.poppins(
                fontSize: 22,
                fontWeight: FontWeight.w800,
                color: const Color(0xFF1E293B),
              ),
            ),

            const SizedBox(height: 8),

            Text(
              course['details'],
              style: GoogleFonts.poppins(
                fontSize: 13,
                color: const Color(0xFF64748B),
              ),
            ),

            const SizedBox(height: 15),

            Row(
              children: [
                _infoItem(Icons.play_circle_outline, course['lessons']),

                const SizedBox(width: 15),

                _infoItem(Icons.access_time, course['duration']),

                const SizedBox(width: 15),

                _infoItem(Icons.people_outline, '${course['students']}'),
              ],
            ),

            const SizedBox(height: 20),

            Container(
              padding: const EdgeInsets.all(16),

              decoration: BoxDecoration(
                color: Colors.white,

                borderRadius: BorderRadius.circular(14),

                border: Border.all(color: const Color(0xFFE2E8F0)),
              ),

              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,

                children: [
                  Text(
                    'About this course',
                    style: GoogleFonts.poppins(
                      fontSize: 16,
                      fontWeight: FontWeight.bold,
                    ),
                  ),

                  const SizedBox(height: 8),

                  Text(
                    'Learn from basics to advanced concepts with practical projects, examples and complete learning material.',
                    style: GoogleFonts.poppins(
                      fontSize: 12,
                      height: 1.6,
                      color: const Color(0xFF64748B),
                    ),
                  ),
                ],
              ),
            ),

            const SizedBox(height: 15),

            Container(
              padding: const EdgeInsets.all(16),

              decoration: BoxDecoration(
                color: Colors.white,

                borderRadius: BorderRadius.circular(14),

                border: Border.all(color: const Color(0xFFE2E8F0)),
              ),

              child: Row(
                children: [
                  Text(
                    course['price'],
                    style: GoogleFonts.poppins(
                      fontSize: 22,
                      fontWeight: FontWeight.w800,
                      color: const Color(0xFF0052CC),
                    ),
                  ),

                  const SizedBox(width: 10),

                  Text(
                    course['oldPrice'],
                    style: GoogleFonts.poppins(
                      fontSize: 12,
                      decoration: TextDecoration.lineThrough,
                      color: const Color(0xFF94A3B8),
                    ),
                  ),
                ],
              ),
            ),

            const SizedBox(height: 90),
          ],
        ),
      ),
    );
  }

  Widget _infoItem(IconData icon, String text) {
    return Expanded(
      child: Column(
        children: [
          Icon(icon, color: const Color(0xFF0052CC), size: 20),

          const SizedBox(height: 4),

          Text(
            text,
            textAlign: TextAlign.center,
            style: GoogleFonts.poppins(
              fontSize: 8.5,
              fontWeight: FontWeight.w600,
              color: const Color(0xFF64748B),
            ),
          ),
        ],
      ),
    );
  }
}

// ===================================================================
// ONLY THESE 4 COURSES
// ===================================================================

final List<Map<String, dynamic>> popularCourses = [
  {
    'title': 'Complete Flutter Development',
    'details': 'Flutter • Dart • Firebase',
    'price': '₹1,999',
    'oldPrice': '₹3,999',
    'rating': '4.9',
    'students': '2.4K',
    'tag': 'BESTSELLER',
    'tagColor': const Color(0xFFFF9500),
    'color': const Color(0xFF075985),
    'icon': Icons.flutter_dash,
    'duration': '42 Hours',
    'lessons': '120 Lessons',
  },
  {
    'title': 'Web Development Masterclass',
    'details': 'HTML • CSS • JavaScript',
    'price': '₹1,499',
    'oldPrice': '₹2,999',
    'rating': '4.8',
    'students': '1.8K',
    'tag': 'POPULAR',
    'tagColor': const Color(0xFF34C759),
    'color': const Color(0xFF064E3B),
    'icon': Icons.language,
    'duration': '36 Hours',
    'lessons': '98 Lessons',
  },
  {
    'title': 'Python Programming Course',
    'details': 'Python • Projects • AI Basics',
    'price': '₹1,299',
    'oldPrice': '₹2,499',
    'rating': '4.8',
    'students': '3.1K',
    'tag': 'TRENDING',
    'tagColor': const Color(0xFF007AFF),
    'color': const Color(0xFF172554),
    'icon': Icons.code,
    'duration': '30 Hours',
    'lessons': '85 Lessons',
  },
  {
    'title': 'UI/UX Design Masterclass',
    'details': 'Figma • UI • UX • Prototypes',
    'price': '₹999',
    'oldPrice': '₹1,999',
    'rating': '4.7',
    'students': '1.2K',
    'tag': 'NEW',
    'tagColor': const Color(0xFFAF52DE),
    'color': const Color(0xFF3B0764),
    'icon': Icons.design_services,
    'duration': '24 Hours',
    'lessons': '65 Lessons',
  },
];

// ===================================================================
// LOGIN SCREEN PLACEHOLDER
// ===================================================================

class LoginScreen extends StatelessWidget {
  const LoginScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: Text(
          'Login Screen',
          style: GoogleFonts.poppins(fontSize: 20, fontWeight: FontWeight.bold),
        ),
      ),
    );
  }
}
