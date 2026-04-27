
import 'package:get/get.dart';
import 'package:ozie_solution_ui/app/routes/app_routes.dart';

class ActiveTripsController extends GetxController {
  void viewTripDetails(String id) {
    // Navigate to trip details
  }

  void messageGuest(String name) {
    Get.toNamed(
      Routes.chatDetail,
      arguments: name,
    );
  }
}
