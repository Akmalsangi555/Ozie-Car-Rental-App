import 'package:get/get.dart';
import 'package:ozie_solution_ui/app/routes/app_routes.dart';

class PaymentSuccessController extends GetxController {
  void viewBooking() => Get.offNamedUntil(Routes.guestNavigationBar, (r) => false);
  void viewReceipt() => Get.toNamed(Routes.eReceipt);
}
