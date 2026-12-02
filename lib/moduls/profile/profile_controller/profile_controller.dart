import 'dart:io';

import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:image_cropper/image_cropper.dart';
import 'package:image_picker/image_picker.dart';

class ProfileController extends GetxController {
  // ============================================================
  // TEXT CONTROLLERS
  // ============================================================

  final nameController = TextEditingController();
  final emailController = TextEditingController();
  final collegeController = TextEditingController();
  final courseController = TextEditingController();
  final cityController = TextEditingController();

  // ============================================================
  // OBSERVABLES
  // ============================================================

  final isEditing = false.obs;
  final isSaving = false.obs;

  final selectedImagePath = ''.obs;

  // ============================================================
  // IMAGE PICKER
  // ============================================================

  final ImagePicker _picker = ImagePicker();

  // ============================================================
  // PROFILE DATA
  // ============================================================

  final List<String> colleges = [
    "Babu Banarasi Das University",
    "Amity University",
    "Integral University",
    "University of Lucknow",
  ];

  final List<String> courses = [
    "Full Stack Development",
    "Mobile App Development",
    "Web Development",
    "Digital Marketing",
    "SEO Services",
    "UI/UX Design",
  ];

  final List<String> cities = [
    "Lucknow, Uttar Pradesh",
    "Delhi, NCR",
    "Mumbai, Maharashtra",
    "Bangalore, Karnataka",
  ];

  // ============================================================
  // IMAGE GETTER
  // ============================================================

  ImageProvider? get profileImage {
    if (selectedImagePath.value.isEmpty) {
      return null;
    }

    final file = File(selectedImagePath.value);

    if (!file.existsSync()) {
      return null;
    }

    return FileImage(file);
  }

  // ============================================================
  // INITIALIZE DATA FROM SIGNUP
  // ============================================================

  void setSignupData({
    required String name,
    required String email,
    required String college,
    required String course,
    required String city,
    required String imagePath,
  }) {
    nameController.text = name;
    emailController.text = email;
    collegeController.text = college;
    courseController.text = course;
    cityController.text = city;
    selectedImagePath.value = imagePath;
  }

  // ============================================================
  // INITIALIZE FROM MAP
  // ============================================================

  void setUserData(Map<String, dynamic> data) {
    nameController.text = data['name']?.toString() ?? '';
    emailController.text = data['email']?.toString() ?? '';
    collegeController.text = data['college']?.toString() ?? '';
    courseController.text = data['course']?.toString() ?? '';
    cityController.text = data['city']?.toString() ?? '';
    selectedImagePath.value = data['imagePath']?.toString() ?? '';
  }

  // ============================================================
  // START EDITING
  // ============================================================

  void startEditing() {
    isEditing.value = true;
  }

  // ============================================================
  // CANCEL EDITING
  // ============================================================

  void cancelEditing() {
    isEditing.value = false;
  }

  // ============================================================
  // SAVE PROFILE
  // ============================================================

  Future<void> saveProfile() async {
    if (isSaving.value) return;

    isSaving.value = true;

    await Future.delayed(const Duration(milliseconds: 700));

    isSaving.value = false;
    isEditing.value = false;

    Get.snackbar(
      "Profile Updated",
      "Your profile has been updated successfully.",
      snackPosition: SnackPosition.BOTTOM,
      backgroundColor: const Color(0xff2563EB),
      colorText: Colors.white,
      margin: const EdgeInsets.all(15),
      borderRadius: 12,
      duration: const Duration(seconds: 2),
    );
  }

  // ============================================================
  // PICK & CROP PROFILE IMAGE
  // ============================================================

  Future<void> pickAndCropImage() async {
    if (!isEditing.value) return;

    final XFile? pickedFile = await _picker.pickImage(
      source: ImageSource.gallery,
    );

    if (pickedFile == null) return;

    final CroppedFile? croppedFile = await ImageCropper().cropImage(
      sourcePath: pickedFile.path,
      aspectRatio: const CropAspectRatio(
        ratioX: 1,
        ratioY: 1,
      ),
      uiSettings: [
        AndroidUiSettings(
          toolbarTitle: 'Crop Image',
          toolbarColor: const Color(0xff2563EB),
          toolbarWidgetColor: Colors.white,
          lockAspectRatio: true,
          hideBottomControls: true,
        ),
        IOSUiSettings(
          title: 'Crop Image',
          aspectRatioLockEnabled: true,
        ),
      ],
    );

    if (croppedFile != null) {
      selectedImagePath.value = croppedFile.path;
    }
  }

  // ============================================================
  // INPUT DECORATION
  // ============================================================

  InputDecoration inputDecoration({
    required String label,
    required IconData icon,
  }) {
    return InputDecoration(
      labelText: label,

      labelStyle: GoogleFonts.poppins(
        fontSize: 12,
        fontWeight: FontWeight.w500,
        color: const Color(0xff2563EB),
      ),

      floatingLabelStyle: GoogleFonts.poppins(
        fontSize: 12,
        fontWeight: FontWeight.w600,
        color: const Color(0xff2563EB),
      ),

      prefixIcon: Icon(
        icon,
        color: const Color(0xff2563EB),
        size: 21,
      ),

      // IMPORTANT
      filled: true,
      fillColor: const Color(0xFFE3F2FD),

      contentPadding: const EdgeInsets.symmetric(
        horizontal: 16,
        vertical: 16,
      ),

      border: OutlineInputBorder(
        borderRadius: BorderRadius.circular(14),
        borderSide: BorderSide(
          color: Colors.black.withOpacity(0.08),
          width: 0.8,
        ),
      ),

      enabledBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(14),
        borderSide: BorderSide(
          color: Colors.black.withOpacity(0.08),
          width: 0.8,
        ),
      ),

      focusedBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(14),
        borderSide: const BorderSide(
          color: Color(0xff2563EB),
          width: 1.2,
        ),
      ),
    );
  }
  // ============================================================
  // COLLEGE
  // ============================================================

  void selectCollege() {
    showSearchableList(
      title: "Select College",
      items: colleges,
      controller: collegeController,
    );
  }

  // ============================================================
  // COURSE
  // ============================================================

  void selectCourse() {
    showSearchableList(
      title: "Select Course",
      items: courses,
      controller: courseController,
    );
  }

  // ============================================================
  // CITY
  // ============================================================

  void selectCity() {
    showSearchableList(
      title: "Select City",
      items: cities,
      controller: cityController,
    );
  }

  // ============================================================
  // SEARCHABLE LIST
  // ============================================================

  void showSearchableList({
    required String title,
    required List<String> items,
    required TextEditingController controller,
  }) {
    final searchText = ''.obs;

    Get.bottomSheet(
      Container(
        height: Get.height * 0.65,
        padding: const EdgeInsets.all(16),
        decoration: const BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.vertical(
            top: Radius.circular(24),
          ),
        ),
        child: Column(
          children: [
            Container(
              width: 45,
              height: 5,
              decoration: BoxDecoration(
                color: Colors.grey.shade300,
                borderRadius: BorderRadius.circular(20),
              ),
            ),

            const SizedBox(height: 18),

            Text(
              title,
              style: GoogleFonts.poppins(
                fontSize: 19,
                fontWeight: FontWeight.w700,
                color: const Color(0xff2563EB),
              ),
            ),

            const SizedBox(height: 18),

            TextField(
              onChanged: (value) {
                searchText.value = value;
              },
              style: GoogleFonts.poppins(
                fontSize: 14,
                fontWeight: FontWeight.w500,
              ),
              decoration: InputDecoration(
                hintText: "Search here...",
                hintStyle: GoogleFonts.poppins(
                  fontSize: 13,
                  color: Colors.grey,
                ),
                prefixIcon: const Icon(
                  Icons.search,
                  color: Color(0xff2563EB),
                ),
                filled: true,
                fillColor: Colors.grey.shade100,
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(14),
                  borderSide: BorderSide.none,
                ),
              ),
            ),

            const SizedBox(height: 15),

            Expanded(
              child: Obx(() {
                final filtered = items.where((item) {
                  return item.toLowerCase().contains(
                    searchText.value.toLowerCase(),
                  );
                }).toList();

                return ListView.separated(
                  itemCount: filtered.length,
                  separatorBuilder: (_, __) {
                    return Divider(
                      color: Colors.grey.shade200,
                    );
                  },
                  itemBuilder: (context, index) {
                    final item = filtered[index];

                    return ListTile(
                      leading: const Icon(
                        Icons.school_outlined,
                        color: Color(0xff2563EB),
                      ),
                      title: Text(
                        item,
                        style: GoogleFonts.poppins(
                          fontSize: 14,
                          fontWeight: FontWeight.w600,
                          color: Colors.black87,
                        ),
                      ),
                      trailing: const Icon(
                        Icons.arrow_forward_ios,
                        size: 14,
                        color: Color(0xff2563EB),
                      ),
                      onTap: () {
                        controller.text = item;
                        Get.back();
                      },
                    );
                  },
                );
              }),
            ),
          ],
        ),
      ),
      isScrollControlled: true,
    );
  }

  // ============================================================
  // DISPOSE
  // ============================================================

  @override
  void onClose() {
    nameController.dispose();
    emailController.dispose();
    collegeController.dispose();
    courseController.dispose();
    cityController.dispose();

    super.onClose();
  }
}