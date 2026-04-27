
import 'package:get/get.dart';
import 'checkIn_checkOut_controller.dart';

class CheckinCheckoutBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut(() => CheckinCheckoutController());
  }
}
