import 'package:get/get_navigation/src/routes/get_route.dart';
import 'package:gtech_academy/moduls/login/login_binding/login_binding.dart';
import 'package:gtech_academy/moduls/login/login_screen/login_screen.dart';
import 'package:gtech_academy/moduls/signup/signup_binding/signup_binding.dart';
import 'package:gtech_academy/moduls/signup/signup_screen/signup_screen.dart';
import 'package:gtech_academy/moduls/verification/verification_binding/verification_binding.dart';
import 'package:gtech_academy/moduls/verification/verification_screen/verification_screen.dart';
import 'package:gtech_academy/moduls/welcome/welcome_binding/welcome_binding.dart';
import 'package:gtech_academy/moduls/welcome/welcome_screen/welcome_screen.dart';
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
      name: Routes.signup,
      page: () => SignupScreen(),
      binding: SignupBinding(),
    ),GetPage(
      name: Routes.login,
      page: () => LoginScreen(),
      binding: LoginBinding(),
    ),GetPage(
      name: Routes.verification,
      page: () => VerificationScreen(),
      binding: VerificationBinding(),
    ),
  ];
}