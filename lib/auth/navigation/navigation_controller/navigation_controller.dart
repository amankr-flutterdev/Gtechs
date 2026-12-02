import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:gtech_academy/moduls/download/download_screen/download_screen.dart';

import '../../../moduls/courses/courses_screen/courses_screen.dart';
import '../../../moduls/home/home_screen/home_screen.dart';
import '../../../moduls/profile/profile_screen/profile_screen.dart';
import '../../../moduls/profile/profile_controller/profile_controller.dart';

class NavigationController extends GetxController {
  final currentIndex = 0.obs;

  @override
  void onInit() {
    super.onInit();

    // ProfileController already exists from SignupController.
    // If it doesn't exist, create it.
    if (!Get.isRegistered<ProfileController>()) {
      Get.put(
        ProfileController(),
        permanent: true,
      );
    }
  }

  final List<Widget> pages = [
    const HomeScreen(),
    const CoursesScreen(),
    const Scaffold(
      body: Center(
        child: Text("Learning"),
      ),
    ),
    DownloadScreen(),
    const ProfileScreen(),
  ];

  void changeIndex(int index) {
    currentIndex.value = index;
  }
}