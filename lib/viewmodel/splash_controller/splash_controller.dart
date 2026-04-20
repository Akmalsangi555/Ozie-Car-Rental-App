
import 'package:get/get.dart';
import 'package:ozie_solution_ui/app/routes/app_routes.dart';

class SplashController extends GetxController {

  @override
  void onInit() {
    super.onInit();
    navigateToNext();
  }

  void navigateToNext() async {
    await Future.delayed(const Duration(seconds: 3));
    // Get.offNamed(Routes.getStartedScreen);
    Get.offNamed(Routes.getStartedScreen);
  }
}
