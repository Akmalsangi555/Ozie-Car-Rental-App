
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:ozie_solution_ui/app/utils/constant_images.dart';
import '../../viewmodel/splash_controller/splash_controller.dart';

class SplashView extends GetView<SplashController> {

  const SplashView({super.key});

  @override
  Widget build(BuildContext context) {
    // Ensure controller is initialized if lazy-loaded, though we use Get.put
    // final controller = Get.find<SplashController>();

    return Scaffold(
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Image.asset(ConstantImages.splashImage),
          ],
        ),
      ),
    );
  }
}
