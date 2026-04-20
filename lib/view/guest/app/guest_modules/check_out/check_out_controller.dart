import 'package:get/get.dart';
import 'package:ozie_solution_ui/app/routes/app_routes.dart';

class CheckOutController extends GetxController {
  final fuelLevel = 'Half Tank'.obs;
  final odometer = '29,120 km'.obs;
  final guestNotes = 'Returned on time and in good condition.'.obs;

  void confirmCheckOut() {
    Get.offNamedUntil(Routes.guestNavigationBar, (r) => false);
    Get.snackbar('Check-Out Confirmed', 'Vehicle check-out completed successfully', snackPosition: SnackPosition.TOP);
  }
}
