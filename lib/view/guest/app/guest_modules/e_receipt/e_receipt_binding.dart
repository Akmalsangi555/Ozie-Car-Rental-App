import 'package:get/get.dart';
import 'e_receipt_controller.dart';
class EReceiptBinding extends Bindings {
  @override
  void dependencies() => Get.lazyPut<EReceiptController>(() => EReceiptController());
}
