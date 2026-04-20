import 'package:get/get.dart';

class CheckInController extends GetxController {
  final fuelLevel = 'Half Tank'.obs;
  final odometer = '29,120 km'.obs;
  final guestNotes = 'Returned on time and in good condition.'.obs;

  void confirmCheckIn() {
    Get.back();
    Get.snackbar('Check-In Confirmed', 'Vehicle check-in completed successfully', snackPosition: SnackPosition.TOP);
  }
}
