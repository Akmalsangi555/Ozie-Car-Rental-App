import 'package:get/get.dart';
import 'package:ozie_solution_ui/app/routes/app_routes.dart';

class OwnerHomeController extends GetxController {
  // Add observables for stats and lists
  var activeCars = 12.obs;
  var totalEarnings = 1520.50.obs;
  var incomingBookings = 5.obs;
  var rating = 4.8.obs;

  void addNewCar() {
    Get.toNamed(Routes.addEditVehicle);
  }

  void goToEarnings() {
    Get.toNamed(Routes.earnings);
  }

  void goToReviews() {
    Get.toNamed(Routes.ratingsReviews);
  }

  void goToMessages() {
    // Navigate to messages
  }
}
