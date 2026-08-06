import 'package:get/get.dart';
import 'package:video_player/video_player.dart';
import '../../../routes/app_routes.dart';
import '../../welcome/welcome_binding/welcome_binding.dart';
import '../../welcome/welcome_screen/welcome_screen.dart';

class SplashController extends GetxController {
  late VideoPlayerController videoController;

  @override
  void onInit() {
    super.onInit();

    videoController = VideoPlayerController.asset('assets/video/splash.mp4');

    videoController.initialize().then((_) {
      videoController
        ..setLooping(false)
        ..setVolume(0)
        ..play();

      update();

      videoController.addListener(_videoListener);
    });
  }

  void _videoListener() {
    if (videoController.value.isInitialized &&
        videoController.value.position >= videoController.value.duration) {
      videoController.removeListener(_videoListener);

      Get.off(() => WelcomeScreen(), binding: WelcomeBinding());
    }
  }

  @override
  void onClose() {
    videoController.dispose();
    super.onClose();
  }
}
