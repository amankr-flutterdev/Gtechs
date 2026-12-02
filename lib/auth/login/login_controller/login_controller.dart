import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:get/get.dart';
import 'package:google_sign_in/google_sign_in.dart';

class LoginController extends GetxController {
  // ============================================================
  // CONTROLLERS
  // ============================================================

  final TextEditingController mobileController =
  TextEditingController();

  final TextEditingController emailController =
  TextEditingController();

  // ============================================================
  // STATES
  // ============================================================

  final isLoading = false.obs;
  final isMobileTab = true.obs;
  final isNumberEntered = false.obs;
  final isEmailEntered = false.obs;

  // ============================================================
  // GOOGLE
  // ============================================================

  final GoogleSignIn _googleSignIn =
  GoogleSignIn.standard(scopes: ['email']);

  // ============================================================
  // INIT
  // ============================================================

  @override
  void onInit() {
    super.onInit();

    mobileController.addListener(_mobileListener);
    emailController.addListener(_emailListener);
  }

  // ============================================================
  // LISTENERS
  // ============================================================

  void _mobileListener() {
    if (isClosed) return;

    isNumberEntered.value =
        mobileController.text.trim().length == 10;
  }

  void _emailListener() {
    if (isClosed) return;

    isEmailEntered.value =
        emailController.text.trim().isNotEmpty;
  }

  // ============================================================
  // GOOGLE SIGN IN
  // ============================================================

  Future<void> signInWithGoogle() async {
    if (isLoading.value) return;

    try {
      isLoading.value = true;

      await _googleSignIn.signOut();

      final GoogleSignInAccount? googleUser =
      await _googleSignIn.signIn();

      if (googleUser == null) {
        isLoading.value = false;

        Get.snackbar(
          "Cancelled",
          "Google Sign-In cancelled.",
          snackPosition: SnackPosition.BOTTOM,
        );

        return;
      }

      isLoading.value = false;

      Get.offNamed(
        '/profile',
        arguments: {
          "name": googleUser.displayName ?? "",
          "email": googleUser.email,
          "imagePath": googleUser.photoUrl ?? "",
          "mobile": "",
          "college": "",
          "course": "",
          "city": "",
        },
      );
    } catch (e) {
      isLoading.value = false;

      debugPrint("Google Sign-In Error: $e");

      Get.snackbar(
        "Error",
        "Google Sign-In failed. Please try again.",
        snackPosition: SnackPosition.BOTTOM,
      );
    }
  }

  // ============================================================
  // SWITCH TAB
  // ============================================================

  void switchTab(bool isMobile) {
    if (isClosed) return;

    isMobileTab.value = isMobile;
  }

  // ============================================================
  // CONTINUE
  // ============================================================

  void onContinue() {
    if (isClosed) return;

    if (isMobileTab.value) {
      final String mobile =
      mobileController.text.trim();

      if (mobile.length != 10) {
        Get.snackbar(
          "Invalid Number",
          "Please enter a valid 10-digit mobile number.",
          snackPosition: SnackPosition.BOTTOM,
        );

        return;
      }

      Get.toNamed(
        '/verification',
        arguments: {
          'isEmail': false,
          'data': "+91 $mobile",
        },
      );
    } else {
      final String email =
      emailController.text.trim();

      if (email.isEmpty) {
        Get.snackbar(
          "Invalid Email",
          "Please enter your email address.",
          snackPosition: SnackPosition.BOTTOM,
        );

        return;
      }

      Get.toNamed(
        '/verification',
        arguments: {
          'isEmail': true,
          'data': email,
        },
      );
    }
  }

  // ============================================================
  // MOBILE FORMATTERS
  // ============================================================

  List<TextInputFormatter> get mobileInputFormatters => [
    FilteringTextInputFormatter.digitsOnly,
    LengthLimitingTextInputFormatter(10),
  ];

  // ============================================================
  // CLOSE
  // ============================================================

  @override
  void onClose() {
    mobileController.removeListener(_mobileListener);
    emailController.removeListener(_emailListener);

    mobileController.dispose();
    emailController.dispose();

    super.onClose();
  }
}