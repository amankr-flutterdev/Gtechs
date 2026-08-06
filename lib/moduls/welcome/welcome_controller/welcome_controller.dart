import 'package:get/get.dart';

class WelcomeController extends GetxController {
  RxBool isLoading = false.obs;

  Future<void> onGetStarted() async {
    isLoading.value = true;

    await Future.delayed(const Duration(milliseconds: 1500));

    isLoading.value = false;

    Get.toNamed('/login');
  }
}