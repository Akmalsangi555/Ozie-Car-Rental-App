import 'package:get/get.dart';
import 'package:ozie_solution_ui/app/routes/app_routes.dart';

class ProfileController extends GetxController {
  void goToEditProfile() => Get.toNamed(Routes.editProfile);
  void goToPaymentMethods() => Get.toNamed(Routes.paymentMethods);
  void goToMyBookings() => Get.toNamed(Routes.tripManagement);
  void goToNotifications() => Get.toNamed(Routes.notifications);
  void logout() => Get.offAllNamed(Routes.guestNavigationBar);
}
