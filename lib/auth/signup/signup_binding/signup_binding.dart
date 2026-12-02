import 'package:get/get.dart';
import '../../navigation/navigation_controller/navigation_controller.dart';
import '../signup_controller/signup_controller.dart';

class SignupBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<SignupController>(() => SignupController(), fenix: true);
    Get.lazyPut<NavigationController>(() => NavigationController());

  }
}
