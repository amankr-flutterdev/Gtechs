import 'dart:async';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class VerificationController extends GetxController {
  late bool isEmail;
  late String userData;

  var otpValues = List.generate(6, (index) => "".obs);
  List<TextEditingController> controllers = List.generate(6, (index) => TextEditingController());
  List<FocusNode> focusNodes = List.generate(6, (index) => FocusNode());

  var timerCount = 30.obs;
  var canResend = false.obs;
  Timer? _timer;

  var isOtpComplete = false.obs;

  @override
  void onInit() {
    super.onInit();
    isEmail = Get.arguments['isEmail'] ?? false;
    userData = Get.arguments['data'] ?? "";
    startTimer();
  }

  void startTimer() {
    timerCount.value = 30;
    canResend.value = false;
    _timer?.cancel();
    _timer = Timer.periodic(const Duration(seconds: 1), (timer) {
      if (timerCount.value > 0) {
        timerCount.value--;
      } else {
        canResend.value = true;
        _timer?.cancel();
      }
    });
  }

  void resendOtp() {
    if (canResend.value) {
      Get.snackbar(
        "Success",
        isEmail ? "OTP resent to your email address." : "OTP resent to your mobile number.",
        snackPosition: SnackPosition.BOTTOM,
        backgroundColor: Colors.green,
        colorText: Colors.white,
      );
      startTimer();
    }
  }

  void onOtpChanged(String value, int index) {
    otpValues[index].value = value;

    bool complete = true;
    for (var val in otpValues) {
      if (val.value.trim().isEmpty) {
        complete = false;
        break;
      }
    }
    isOtpComplete.value = complete;

    if (value.isNotEmpty && index < 5) {
      focusNodes[index + 1].requestFocus();
    }
  }

  void handleBackspace(String value, int index) {
    if (value.isEmpty && index > 0) {
      focusNodes[index - 1].requestFocus();
      controllers[index - 1].clear();
      otpValues[index - 1].value = "";
      isOtpComplete.value = false;
    }
  }

  var isLoading = false.obs;

  Future<void> verifyOtp() async {
    if (isLoading.value) return;

    isLoading.value = true;

    String fullOtp = otpValues.map((e) => e.value).join();

    print("Verifying OTP: $fullOtp");

    await Future.delayed(const Duration(milliseconds: 1500));

    isLoading.value = false;

    Get.toNamed('/signup');  }

  @override
  void onClose() {
    _timer?.cancel();
    for (var controller in controllers) {
      controller.dispose();
    }
    for (var node in focusNodes) {
      node.dispose();
    }
    super.onClose();
  }

}
