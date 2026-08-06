import 'dart:io';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:image_picker/image_picker.dart';
import 'package:image_cropper/image_cropper.dart';

import '../../home/home_binding/home_binding.dart';
import '../../home/home_screen/home_screen.dart';

class SignupController extends GetxController {
  final nameController = TextEditingController(text: "");
  final mobileController = TextEditingController(text: "");
  final emailController = TextEditingController(text: "");

  var isFormValid = false.obs;
  var isLoading = false.obs;
  var selectedCollege = "".obs;
  var selectedCourse = "".obs;
  var selectedCity = "".obs;
  var selectedImagePath = "".obs;

  final ImagePicker _picker = ImagePicker();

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

  void pickAndCropImage() async {
    final XFile? pickedFile = await _picker.pickImage(
      source: ImageSource.gallery,
    );

    if (pickedFile == null) return;

    final CroppedFile? croppedFile = await ImageCropper().cropImage(
      sourcePath: pickedFile.path,
      aspectRatio: const CropAspectRatio(ratioX: 1, ratioY: 1),
      uiSettings: [
        AndroidUiSettings(
          toolbarTitle: 'Crop Image',
          toolbarColor: const Color(0xff2563EB),
          toolbarWidgetColor: Colors.white,
          lockAspectRatio: true,
          hideBottomControls: true,
        ),
        IOSUiSettings(title: 'Crop Image', aspectRatioLockEnabled: true),
      ],
    );

    if (croppedFile != null) {
      selectedImagePath.value = croppedFile.path;
    }
  }

  Future<void> onGetStarted() async {
    if (!isFormValid.value || isLoading.value) return;

    isLoading.value = true;

    await Future.delayed(const Duration(milliseconds: 1500));

    var userData = {
      "name": nameController.text,
      "email": emailController.text,
      "college": selectedCollege.value,
      "course": selectedCourse.value,
      "city": selectedCity.value,
      "imagePath": selectedImagePath.value,
    };

    isLoading.value = false;

    Get.toNamed('/profile', arguments: userData);
  }

  void showSearchableList({
    required String title,
    required List<String> items,
    required RxString targetVariable,
  }) {
    var searchText = "".obs;

    Get.bottomSheet(
      Container(
        padding: const EdgeInsets.all(16),
        height: Get.height * 0.65,
        decoration: const BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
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
                fontSize: 20,
                fontWeight: FontWeight.w700,
                color: const Color(0xff2563EB),
              ),
            ),

            const SizedBox(height: 18),

            TextField(
              style: GoogleFonts.poppins(
                fontSize: 15,
                fontWeight: FontWeight.w500,
              ),
              decoration: InputDecoration(
                hintText: "Search here...",
                hintStyle: GoogleFonts.poppins(
                  color: Colors.grey,
                  fontSize: 14,
                ),
                prefixIcon: const Icon(Icons.search, color: Color(0xff2563EB)),
                filled: true,
                fillColor: Colors.grey.shade100,
                contentPadding: const EdgeInsets.symmetric(vertical: 15),
                enabledBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(14),
                  borderSide: BorderSide(color: Colors.grey.shade300),
                ),
                focusedBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(14),
                  borderSide: const BorderSide(
                    color: Color(0xff2563EB),
                    width: 1.5,
                  ),
                ),
              ),
              onChanged: (value) => searchText.value = value,
            ),

            const SizedBox(height: 15),

            Expanded(
              child: Obx(() {
                final filteredList = items.where((item) {
                  return item.toLowerCase().contains(
                    searchText.value.toLowerCase(),
                  );
                }).toList();

                final queryNotEmpty = searchText.value.trim().isNotEmpty;

                final exactMatchFound = items.any(
                  (item) =>
                      item.toLowerCase() ==
                      searchText.value.trim().toLowerCase(),
                );

                return ListView.separated(
                  itemCount:
                      filteredList.length +
                      (queryNotEmpty && !exactMatchFound ? 1 : 0),
                  separatorBuilder: (_, __) =>
                      Divider(color: Colors.grey.shade200, height: 1),
                  itemBuilder: (context, index) {
                    if (index < filteredList.length) {
                      return ListTile(
                        leading: const Icon(
                          Icons.school_outlined,
                          color: Color(0xff2563EB),
                        ),
                        title: Text(
                          filteredList[index],
                          style: GoogleFonts.poppins(
                            fontSize: 15,
                            fontWeight: FontWeight.w600,
                            color: const Color(0xff2563EB),
                          ),
                        ),
                        trailing: const Icon(
                          Icons.arrow_forward_ios,
                          size: 16,
                          color: Color(0xff2563EB),
                        ),
                        onTap: () {
                          targetVariable.value = filteredList[index];
                          Get.back();
                        },
                      );
                    }

                    String customInput = searchText.value.trim();

                    return ListTile(
                      leading: const Icon(
                        Icons.add_circle,
                        color: Color(0xff2563EB),
                      ),
                      title: Text(
                        'Add "$customInput"',
                        style: GoogleFonts.poppins(
                          fontSize: 15,
                          fontWeight: FontWeight.w600,
                          color: const Color(0xff2563EB),
                        ),
                      ),
                      onTap: () {
                        targetVariable.value = customInput;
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

  @override
  void onInit() {
    super.onInit();

    nameController.addListener(validateForm);
    emailController.addListener(validateForm);

    ever(selectedCollege, (_) => validateForm());
    ever(selectedCourse, (_) => validateForm());
    ever(selectedCity, (_) => validateForm());
  }

  void validateForm() {
    isFormValid.value =
        nameController.text.trim().isNotEmpty &&
        GetUtils.isEmail(emailController.text.trim()) &&
        selectedCollege.value.trim().isNotEmpty &&
        selectedCourse.value.trim().isNotEmpty &&
        selectedCity.value.trim().isNotEmpty;
  }

  void startLoadingAndNavigate() async {
    isLoading.value = true;

    Get.dialog(
      const Scaffold(
        backgroundColor: Colors.white,
        body: Center(
          child: CircularProgressIndicator(
            valueColor: AlwaysStoppedAnimation<Color>(Color(0xFF0F5BFF)),
          ),
        ),
      ),
      barrierDismissible: false,
    );

    await Future.delayed(const Duration(seconds: 3));

    isLoading.value = false;

    Get.back();
    Get.offAll(() => const HomeScreen(), binding: HomeBinding());
  }

  @override
  void onClose() {
    nameController.dispose();
    emailController.dispose();
    super.onClose();
  }
}
