import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:image_picker/image_picker.dart';
import 'package:image_cropper/image_cropper.dart';
import '../../../moduls/profile/profile_controller/profile_controller.dart';
import '../../../routes/app_routes.dart';

class SignupController extends GetxController {
  // ============================================================
  // TEXT CONTROLLERS
  // ============================================================

  final nameController = TextEditingController();
  final mobileController = TextEditingController();
  final emailController = TextEditingController();

  // ============================================================
  // OBSERVABLES
  // ============================================================

  final isFormValid = false.obs;
  final isLoading = false.obs;

  final selectedCollege = ''.obs;
  final selectedCourse = ''.obs;
  final selectedCity = ''.obs;
  final selectedImagePath = ''.obs;

  final ImagePicker _picker = ImagePicker();

  // ============================================================
  // LISTS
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
  // PICK IMAGE
  // ============================================================

  Future<void> pickAndCropImage() async {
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
  // FORM VALIDATION
  // ============================================================

  void validateForm() {
    isFormValid.value =
        nameController.text.trim().isNotEmpty &&
            GetUtils.isEmail(emailController.text.trim()) &&
            selectedCollege.value.trim().isNotEmpty &&
            selectedCourse.value.trim().isNotEmpty &&
            selectedCity.value.trim().isNotEmpty;
  }

  // ============================================================
  // CONTINUE
  // ============================================================

  Future<void> startLoadingAndNavigate() async {
    validateForm();

    if (!isFormValid.value) {
      Get.snackbar(
        "Incomplete Profile",
        "Please fill all required fields.",
        snackPosition: SnackPosition.BOTTOM,
        backgroundColor: Colors.red,
        colorText: Colors.white,
      );

      return;
    }

    if (isLoading.value) return;

    isLoading.value = true;

    Get.dialog(
      const Scaffold(
        backgroundColor: Colors.white,
        body: Center(
          child: CircularProgressIndicator(
            color: Color(0xff2563EB),
          ),
        ),
      ),
      barrierDismissible: false,
    );

    await Future.delayed(
      const Duration(seconds: 2),
    );

    // ==========================================================
    // PROFILE CONTROLLER ME SIGNUP DATA SAVE
    // ==========================================================

    final profileController = Get.isRegistered<ProfileController>()
        ? Get.find<ProfileController>()
        : Get.put(ProfileController(), permanent: true);

    profileController.setSignupData(
      name: nameController.text.trim(),
      email: emailController.text.trim(),
      college: selectedCollege.value.trim(),
      course: selectedCourse.value.trim(),
      city: selectedCity.value.trim(),
      imagePath: selectedImagePath.value,
    );

    isLoading.value = false;

    // Close loading dialog
    if (Get.isDialogOpen == true) {
      Get.back();
    }

    // ==========================================================
    // GO TO NAVIGATION
    // ==========================================================

    Get.offAllNamed(Routes.nav);
  }

  // ============================================================
  // SEARCHABLE LIST
  // ============================================================

  void showSearchableList({
    required String title,
    required List<String> items,
    required RxString targetVariable,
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
                fontSize: 20,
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
                final filteredList = items.where((item) {
                  return item.toLowerCase().contains(
                    searchText.value.toLowerCase(),
                  );
                }).toList();

                return ListView.separated(
                  itemCount: filteredList.length,
                  separatorBuilder: (_, __) {
                    return Divider(
                      color: Colors.grey.shade200,
                    );
                  },
                  itemBuilder: (context, index) {
                    final item = filteredList[index];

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
                        ),
                      ),
                      trailing: const Icon(
                        Icons.arrow_forward_ios,
                        size: 14,
                        color: Color(0xff2563EB),
                      ),
                      onTap: () {
                        targetVariable.value = item;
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
  // INIT
  // ============================================================

  @override
  void onInit() {
    super.onInit();

    nameController.addListener(validateForm);
    emailController.addListener(validateForm);

    ever(selectedCollege, (_) => validateForm());
    ever(selectedCourse, (_) => validateForm());
    ever(selectedCity, (_) => validateForm());

    validateForm();
  }

  // ============================================================
  // DISPOSE
  // ============================================================

  @override
  void onClose() {
    nameController.dispose();
    mobileController.dispose();
    emailController.dispose();

    super.onClose();
  }
}