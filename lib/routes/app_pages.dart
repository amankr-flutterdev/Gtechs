import 'package:get/get_navigation/src/routes/get_route.dart';
import 'package:gtech_academy/moduls/courses/courses_binding/courses_binding.dart';
import 'package:gtech_academy/moduls/courses/courses_screen/courses_screen.dart';
import 'package:gtech_academy/moduls/download/download_binding/download_binding.dart';
import 'package:gtech_academy/moduls/download/download_screen/download_screen.dart';
import 'package:gtech_academy/moduls/home/home_binding/home_binding.dart';
import 'package:gtech_academy/moduls/home/home_screen/home_screen.dart' hide LoginScreen;
import 'package:gtech_academy/moduls/welcome/welcome_binding/welcome_binding.dart';
import 'package:gtech_academy/moduls/welcome/welcome_screen/welcome_screen.dart';
import '../auth/login/login_binding/login_binding.dart';
import '../auth/login/login_screen/login_screen.dart';
import '../auth/navigation/navigation_binding/navigation_binding.dart';
import '../auth/navigation/navigation_screen/navigation_screen.dart';
import '../auth/signup/signup_binding/signup_binding.dart';
import '../auth/signup/signup_screen/signup_screen.dart';
import '../auth/verification/verification_binding/verification_binding.dart';
import '../auth/verification/verification_screen/verification_screen.dart';
import '../moduls/profile/profile_binding/profile_binding.dart';
import '../moduls/profile/profile_screen/profile_screen.dart';
import '../moduls/splash/splash_binding/splash_binding.dart';
import '../moduls/splash/splash_screen/splash_screen.dart';
import 'app_routes.dart';

class AppPages {
  static final page =[
    GetPage(
      name: Routes.splash,
      page: () => SplashScreen(),
      binding: SplashBinding(),
    ),GetPage(
      name: Routes.welcome,
      page: () => WelcomeScreen(),
      binding: WelcomeBinding(),
    ),GetPage(
      name: Routes.login,
      page: () => LoginScreen(),
      binding: LoginBinding(),
    ),GetPage(
      name: Routes.verification,
      page: () => VerificationScreen(),
      binding: VerificationBinding(),
    ),GetPage(
      name: Routes.signup,
      page: () => SignupScreen(),
      binding: SignupBinding(),
    ),GetPage(
      name: Routes.nav,
      page: () =>  NavigationScreen(),
      binding: NavigationBinding(),
    ),
    GetPage(
      name: Routes.home,
      page: () => HomeScreen(),
      binding: HomeBinding(),
    ),GetPage(
      name: Routes.course,
      page: () => CoursesScreen(),
      binding: CoursesBinding(),
    ),GetPage(
      name: Routes.profile,
      page: () => ProfileScreen(),
      binding: ProfileBinding(),
    ),GetPage(
      name: Routes.download,
      page: () => DownloadScreen(),
      binding: DownloadBinding(),
    ),
  ];
}