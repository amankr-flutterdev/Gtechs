import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:carousel_slider/carousel_slider.dart';
import 'package:google_fonts/google_fonts.dart';
import '../home_controller/home_controller.dart';

class HomeScreen extends GetView<HomeController> {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Color(0xFFE3F2FD),
      appBar: AppBar(
        backgroundColor: Color(0xFFE3F2FD),
        elevation: 0,
        centerTitle: true,
        leading: IconButton(
          icon: const Icon(Icons.menu, color: Colors.black, size: 28),
          onPressed: () {},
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
                children: const [
                  TextSpan(
                    text: 'G',
                    style: TextStyle(color: Color(0xff2563EB)),
                  ),
                  TextSpan(
                    text: 'Techs',
                    style: TextStyle(color: Colors.black),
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
        actions: [
          IconButton(
            icon: const Icon(Icons.search, color: Colors.black, size: 26),
            onPressed: () {},
          ),
          Stack(
            alignment: Alignment.center,
            children: [
              IconButton(
                icon: const Icon(
                  Icons.notifications_none_outlined,
                  color: Colors.black,
                  size: 28,
                ),
                onPressed: () {},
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
                  child: const Text(
                    '1',
                    style: TextStyle(
                      fontFamily: 'Poppins',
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
      body: SingleChildScrollView(
        physics: const BouncingScrollPhysics(),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Padding(
              padding: const EdgeInsets.all(16.0),
              child: Container(
                padding: const EdgeInsets.symmetric(horizontal: 16),
                decoration: BoxDecoration(
                  color: const Color(0xFFF5F7FA),
                  borderRadius: BorderRadius.circular(10),
                  border: Border.all(color: const Color(0xFFE2E8F0)),
                ),
                child: const TextField(
                  decoration: InputDecoration(
                    icon: Icon(
                      Icons.search,
                      color: Color(0xFF94A3B8),
                      size: 22,
                    ),
                    hintText: 'Search for courses, topics...',
                    hintStyle: TextStyle(
                      fontFamily: 'Poppins',
                      color: Color(0xFF94A3B8),
                      fontSize: 14,
                    ),
                    border: InputBorder.none,
                  ),
                ),
              ),
            ),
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
                            errorBuilder: (c, e, s) => const SizedBox(),
                          ),
                        ),
                      ),
                      Padding(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 20.0,
                          vertical: 16.0,
                        ),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Text(
                              data['title']!,
                              style: const TextStyle(
                                fontFamily: 'Poppins',
                                color: Colors.white,
                                fontSize: 21,
                                fontWeight: FontWeight.w700,
                                height: 1.25,
                                letterSpacing: 0.3,
                              ),
                            ),
                            const SizedBox(height: 8),
                            Text(
                              data['subtitle']!,
                              style: const TextStyle(
                                fontFamily: 'Poppins',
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
                                  boxShadow: [
                                    BoxShadow(
                                      color: Colors.black.withOpacity(0.15),
                                      blurRadius: 8,
                                      offset: const Offset(0, 4),
                                    ),
                                  ],
                                ),
                                child: Row(
                                  mainAxisSize: MainAxisSize.min,
                                  children: [
                                    Text(
                                      data['buttonText']!,
                                      style: const TextStyle(
                                        fontFamily: 'Poppins',
                                        color: Colors.white,
                                        fontSize: 12,
                                        fontWeight: FontWeight.w600,
                                      ),
                                    ),
                                    const SizedBox(width: 8),
                                    const Icon(
                                      Icons.arrow_forward_ios_rounded,
                                      color: Colors.white,
                                      size: 11,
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
                  bool isActive =
                      controller.currentBannerIndex.value == entry.key;
                  return Container(
                    width: isActive ? 16.0 : 8.0,
                    height: 5.0,
                    margin: const EdgeInsets.symmetric(horizontal: 3.0),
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
            const SizedBox(height: 12),
            _buildSectionHeader('Continue Learning', () {
              Get.to(() => const ContinueLearningScreen());
             }),
             Padding(
              padding: const EdgeInsets.symmetric(
                horizontal: 16.0,
                vertical: 8,
              ),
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
                        mainAxisSize: MainAxisSize.min,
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
            const SizedBox(height: 12),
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
                    'Cyber security',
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
            const SizedBox(height: 12),
            _buildSectionHeader('Popular Courses', () {
              Get.to(() => const PopularCoursesScreen());
             }),
             Padding(
              padding: const EdgeInsets.symmetric(
                horizontal: 16.0,
                vertical: 8,
              ),
              child: SizedBox(
                height: 115,
                child: ListView(
                  scrollDirection: Axis.horizontal,
                  physics: const BouncingScrollPhysics(),
                  children: [
                    _buildCourseCard(
                      'React',
                      'BESTSELLER',
                      const Color(0xFF001A40),
                      Colors.amber,
                    ),
                    const SizedBox(width: 12),
                    _buildCourseCard(
                      'Node.js',
                      'POPULAR',
                      const Color(0xFF041E15),
                      const Color(0xFF34C759),
                    ),
                    const SizedBox(width: 12),
                    _buildCourseCard(
                      'Python',
                      'TRENDING',
                      const Color(0xFF001F3F),
                      const Color(0xFF007AFF),
                    ),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 20),
          ],
        ),
      ),
      bottomNavigationBar: Obx(
        () => Container(
          decoration: const BoxDecoration(
            border: Border(top: BorderSide(color: Color(0xFFE2E8F0))),
          ),
          child: BottomNavigationBar(
            currentIndex: controller.currentBottomIndex.value,
            type: BottomNavigationBarType.fixed,
            backgroundColor: Colors.white,
            selectedItemColor: const Color(0xFF0052CC),
            unselectedItemColor: const Color(0xFF94A3B8),
            selectedLabelStyle: const TextStyle(
              fontFamily: 'Poppins',
              fontSize: 10,
              fontWeight: FontWeight.w500,
            ),
            unselectedLabelStyle: const TextStyle(
              fontFamily: 'Poppins',
              fontSize: 10,
              fontWeight: FontWeight.w500,
            ),
            elevation: 0,
            onTap: (index) {
              controller.changeBottomIndex(index);
            },
            items: const [
              BottomNavigationBarItem(
                icon: Icon(Icons.home_filled, size: 24),
                label: 'Home',
              ),
              BottomNavigationBarItem(
                icon: Icon(Icons.menu_book_rounded, size: 24),
                label: 'Courses',
              ),
              BottomNavigationBarItem(
                icon: Icon(Icons.play_circle_outline, size: 24),
                label: 'My Learning',
              ),
              BottomNavigationBarItem(
                icon: Icon(Icons.file_download_outlined, size: 24),
                label: 'Downloads',
              ),
              BottomNavigationBarItem(
                icon: Icon(Icons.person_outline_rounded, size: 24),
                label: 'Profile',
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildSectionHeader(String title, VoidCallback onViewAllTap) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16.0),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(
            title,
            style: const TextStyle(
              fontFamily: 'Poppins',
              fontSize: 16,
              fontWeight: FontWeight.bold,
              color: Color(0xFF1E293B),
            ),
          ),
          GestureDetector(
            onTap: onViewAllTap,
            child: const Text(
              'View All >',
              style: TextStyle(
                fontFamily: 'Poppins',
                color: Color(0xFF0052CC),
                fontSize: 12,
                fontWeight: FontWeight.bold,
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildCategoryItem(IconData icon, String label, Color color) {
    return Padding(
      padding: const EdgeInsets.only(right: 16.0),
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
            child: Center(child: Icon(icon, color: color, size: 24)),
          ),
          const SizedBox(height: 6),
          Text(
            label,
            style: const TextStyle(
              fontFamily: 'Poppins',
              fontSize: 11,
              fontWeight: FontWeight.w500,
              color: Color(0xFF64748B),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildCourseCard(String title, String tag, Color bgColor, Color tagColor) {
    return Container(
      width: 110,
      decoration: BoxDecoration(
        color: bgColor,
        borderRadius: BorderRadius.circular(12),
      ),
      padding: const EdgeInsets.all(8),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 5, vertical: 2),
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(6),
              border: Border.all(color: tagColor, width: 1.5), // इमेज की तरह आउटलाइन बॉर्डर टैग
            ),
            child: Text(
              tag,
              style: GoogleFonts.poppins(
                fontSize: 7.5,
                fontWeight: FontWeight.w800,
                color: tagColor,
                letterSpacing: 0.3,
              ),
            ),
          ),
          const Spacer(),
          Center(
            child: Icon(
              title == 'React'
                  ? Icons.science_outlined
                  : title == 'Node.js'
                  ? Icons.code
                  : Icons.terminal,
              color: tagColor.withOpacity(0.8),
              size: 40,
            ),
          ),
          const Spacer(),
        ],
      ),
    );
  }
}

class CategoriesGridScreen extends StatelessWidget {
  const CategoriesGridScreen({super.key});

  @override
  build(BuildContext context) {
    final List<Map<String, dynamic>> allCategories = [
      {
        'name': 'Development',
        'icon': Icons.credit_card,
        'color': const Color(0xFF0052CC),
      },
      {
        'name': 'Design',
        'icon': Icons.edit_calendar_outlined,
        'color': const Color(0xFFFF9500),
      },
      {
        'name': 'Data Science',
        'icon': Icons.psychology_outlined,
        'color': const Color(0xFF5856D6),
      },
      {
        'name': 'DevOps',
        'icon': Icons.all_inclusive,
        'color': const Color(0xFF00C7BE),
      },
      {
        'name': 'Business',
        'icon': Icons.lock_outline,
        'color': const Color(0xFF34C759),
      },
      {'name': 'Marketing', 'icon': Icons.ads_click, 'color': Colors.pink},
      {
        'name': 'Finance',
        'icon': Icons.monetization_on_outlined,
        'color': Colors.teal,
      },
      {
        'name': 'Photography',
        'icon': Icons.camera_alt_outlined,
        'color': Colors.red,
      },
    ];
    return Scaffold(
      backgroundColor: Color(0xFFE3F2FD),
      appBar: AppBar(
        title: const Text(
          'Categories',
          style: TextStyle(
            fontFamily: 'Poppins',
            color: Colors.black,
            fontWeight: FontWeight.bold,
            fontSize: 18,
          ),
        ),
        backgroundColor: Color(0xFFE3F2FD),
        elevation: 0,
        iconTheme: const IconThemeData(color: Colors.black),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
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
                color: Color(0xFFE3F2FD),
                borderRadius: BorderRadius.circular(12),
                border: Border.all(color: const Color(0xFFE2E8F0)),
              ),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(item['icon'], color: item['color'], size: 28),
                  const SizedBox(height: 8),
                  Text(
                    item['name'],
                    style: const TextStyle(
                      fontFamily: 'Poppins',
                      fontWeight: FontWeight.bold,
                      fontSize: 13,
                      color: Color(0xFF1E293B),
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

class ContinueLearningScreen extends StatelessWidget {
  const ContinueLearningScreen({super.key});

  @override
  build(BuildContext context) => Scaffold(
    backgroundColor: Colors.white,
    appBar: AppBar(
      title: const Text('My Courses', style: TextStyle(fontFamily: 'Poppins')),
    ),
    body: const Center(
      child: Text(
        'Your courses list layout.',
        style: TextStyle(fontFamily: 'Poppins'),
      ),
    ),
  );
}

class PopularCoursesScreen extends StatelessWidget {
  const PopularCoursesScreen({super.key});

  @override
  build(BuildContext context) => Scaffold(
    backgroundColor: Colors.white,
    appBar: AppBar(
      title: const Text(
        'Popular Courses',
        style: TextStyle(fontFamily: 'Poppins'),
      ),
    ),
    body: const Center(
      child: Text(
        'Popular courses list layout.',
        style: TextStyle(fontFamily: 'Poppins'),
      ),
    ),
  );
}
