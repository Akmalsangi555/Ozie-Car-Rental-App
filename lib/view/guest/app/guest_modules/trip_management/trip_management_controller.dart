import 'package:get/get.dart';
import 'package:ozie_solution_ui/app/routes/app_routes.dart';

class TripManagementController extends GetxController {
  final selectedTab = 0.obs;
  final tabs = ['Upcoming', 'Active', 'Recent'];

  void selectTab(int i) => selectedTab.value = i;

  void goToCheckIn() => Get.toNamed(Routes.checkIn);
  void goToCheckOut() => Get.toNamed(Routes.checkOut);
}
