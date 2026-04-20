
import 'package:get/get.dart';
import 'package:ozie_solution_ui/app/routes/app_routes.dart';
import 'package:ozie_solution_ui/data/models/car_model.dart';

class TripPreferenceController extends GetxController {
  late CarModel car;
  final pickupLocation = 'New York (JFK) - John F...'.obs;
  final dropOffLocation = 'New York (JFK) - John F...'.obs;
  final pickupDate = '12/03/26'.obs;
  final pickupTime = '7:12 PM'.obs;
  final dropOffDate = ''.obs;
  final dropOffTime = ''.obs;

  @override
  void onInit() {
    super.onInit();
    if (Get.arguments is CarModel) car = Get.arguments as CarModel;
  }

  void continueBooking() => Get.toNamed(Routes.bookingConfirmation, arguments: car);
}
