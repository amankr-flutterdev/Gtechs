import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:video_player/video_player.dart';
import '../splash_controller/splash_controller.dart';

class SplashScreen extends GetView<SplashController> {
  const SplashScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: GetBuilder<SplashController>(
        builder: (_) {
          if (!controller.videoController.value.isInitialized) {
            return const SizedBox.shrink();
          }

          return Center(
            child: AspectRatio(
              aspectRatio: controller.videoController.value.aspectRatio,
              child: VideoPlayer(
                controller.videoController,
              ),
            ),
          );
        },
      ),
    );
  }
}