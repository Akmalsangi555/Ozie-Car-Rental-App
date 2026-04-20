import 'package:get/get.dart';
import 'package:ozie_solution_ui/view/guest/app/guest_modules/chat/chat_controller.dart';
import 'package:ozie_solution_ui/view/guest/app/guest_modules/home/home_controller.dart';
import 'package:ozie_solution_ui/view/guest/app/guest_modules/profile/profile_controller.dart';
import 'package:ozie_solution_ui/view/guest/app/guest_modules/trip_management/trip_management_controller.dart';
import 'guest_navigation_controller.dart';

class GuestNavigationBarBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<GuestNavigationController>(() => GuestNavigationController());
    Get.put<HomeController>(HomeController());
    Get.put<ChatController>(ChatController());
    Get.put<TripManagementController>(TripManagementController());
    Get.put<ProfileController>(ProfileController());
  }
}
