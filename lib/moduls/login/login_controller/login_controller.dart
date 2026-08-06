import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:google_sign_in/google_sign_in.dart';

class LoginController extends GetxController {
  final mobileController = TextEditingController();
  final emailController = TextEditingController();

  var isLoading = false.obs;


  var isMobileTab = true.obs;
  var isNumberEntered = false.obs;
  var isEmailEntered = false.obs;

  final GoogleSignIn _googleSignIn = GoogleSignIn.standard(
    scopes: ['email'],
  );

  @override
  void onInit() {
    super.onInit();
    mobileController.addListener(() {
      isNumberEntered.value = mobileController.text.trim().isNotEmpty;
    });
    emailController.addListener(() {
      isEmailEntered.value = emailController.text.trim().isNotEmpty;
    });
  }

  Future<void> signInWithGoogle() async {
    try {
      // Optional: Har baar account chooser open hoga
      await _googleSignIn.signOut();

      final GoogleSignInAccount? googleUser = await _googleSignIn.signIn();

      if (googleUser == null) {
        Get.snackbar("Cancelled", "Google Sign-In cancelled.");
        return;
      }

      Get.toNamed('/profile', arguments: {
        "name": googleUser.displayName ?? "",
        "email": googleUser.email,
        "imagePath": googleUser.photoUrl ?? "",
        "mobile": "",
        "college": "",
        "course": "",
        "city": "",
      });
    } catch (e) {
      debugPrint("Google Sign-In Error: $e");

      Get.snackbar(
        "Error",
        "Google Sign-In failed. Please try again.",
        snackPosition: SnackPosition.BOTTOM,
      );
    }
  }
  void switchTab(bool isMobile) {
    isMobileTab.value = isMobile;
  }

  void onContinue() {
    if (isMobileTab.value) {
      Get.toNamed(
          '/verification',
          arguments: {
            'isEmail': false,
            'data': "+91 ${mobileController.text.trim()}"
          }
      );
    } else {
      Get.toNamed(
          '/verification',
          arguments: {
            'isEmail': true,
            'data': emailController.text.trim()
          }
      );
    }
  }


  @override
  void onClose() {
    mobileController.dispose();
    emailController.dispose();
    super.onClose();
  }
}
