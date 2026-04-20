import 'package:get/get.dart';
import 'package:ozie_solution_ui/view/guest/app/guest_modules/chat/chat_controller.dart';
import 'package:ozie_solution_ui/view/guest/app/guest_modules/profile/profile_controller.dart';
import 'package:ozie_solution_ui/view/owner/app/owner_modules/owner_home/owner_home_controller.dart';
import 'package:ozie_solution_ui/view/owner/app/owner_modules/booking_requests/booking_requests_controller.dart';
import 'owner_navigation_controller.dart';

class OwnerNavigationBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<OwnerNavigationController>(() => OwnerNavigationController());
    Get.put<OwnerHomeController>(OwnerHomeController());
    Get.put<BookingRequestsController>(BookingRequestsController());
    Get.put<ChatController>(ChatController());
    Get.put<ProfileController>(ProfileController());
  }
}
