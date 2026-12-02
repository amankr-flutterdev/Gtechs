import 'package:get/get_core/src/get_main.dart';
import 'package:get/get_instance/src/bindings_interface.dart';
import 'package:get/get_instance/src/extension_instance.dart';
import '../../../moduls/courses/courses_controller/courses_controller.dart';
import '../../../moduls/home/home_controller/home_controller.dart';
import '../navigation_controller/navigation_controller.dart';

class NavigationBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<NavigationController>(() => NavigationController());
    Get.lazyPut<HomeController>(() => HomeController(), fenix: true);
    Get.lazyPut<CoursesController>(() => CoursesController(), fenix: true);
  }
}
