import 'package:get/get.dart';

class HomeController extends GetxController {
  var currentBannerIndex = 0.obs;
  var currentBottomIndex = 0.obs;

  final List<Map<String, String>> bannerData = [
    {
      'title': 'Master In-Demand\nSkills Online',
      'subtitle': 'From Industry Experts',
      'buttonText': 'Explore Courses ',
    },
    {
      'title': 'Learn Anytime,\nAnywhere Securely',
      'subtitle': 'Top Quality Content',
      'buttonText': 'View All ',
    },
    {
      'title': 'Upgrade Your\nCareer Today',
      'subtitle': 'Certifications Included',
      'buttonText': 'Get Started ',
    },
  ];

  void changeBannerIndex(int index) {
    currentBannerIndex.value = index;
  }

  void changeBottomIndex(int index) {
    currentBottomIndex.value = index;
  }
}
