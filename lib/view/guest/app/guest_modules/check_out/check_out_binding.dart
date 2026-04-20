import 'package:get/get.dart';
import 'check_out_controller.dart';
class CheckOutBinding extends Bindings {
  @override
  void dependencies() => Get.lazyPut<CheckOutController>(() => CheckOutController());
}
