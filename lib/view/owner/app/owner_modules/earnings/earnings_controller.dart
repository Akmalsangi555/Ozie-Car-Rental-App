import 'package:get/get.dart';

class EarningsController extends GetxController {
  var weeklyPayout = 450.00.obs;
  var upcomingPayout = 120.00.obs;
  var totalEarnings = 1520.50.obs;

  var bankName = 'National Bank'.obs;
  var accountHolder = 'John Doe'.obs;
  var accountNumber = '**** **** 1234'.obs;

  void withdraw() {
    Get.snackbar('Success', 'Withdrawal request sent', snackPosition: SnackPosition.TOP);
  }
}
