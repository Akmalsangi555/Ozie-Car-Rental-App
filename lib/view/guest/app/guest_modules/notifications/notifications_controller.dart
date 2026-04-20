import 'package:get/get.dart';

class NotificationsController extends GetxController {
  final generalNotification = true.obs;
  final sound = true.obs;
  final vibrate = false.obs;
  final specialOffers = true.obs;
  final promoDiscount = false.obs;
  final payments = true.obs;
  final cashback = false.obs;
  final appUpdates = true.obs;

  void save() {
    Get.back();
    Get.snackbar('Success', 'Notification settings saved', snackPosition: SnackPosition.TOP);
  }
}
