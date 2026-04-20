import 'package:get/get.dart';
import 'package:ozie_solution_ui/app/routes/app_routes.dart';

class PaymentMethodsController extends GetxController {
  final selectedMethod = 'Cash'.obs;

  void selectMethod(String method) => selectedMethod.value = method;

  void goToAddCard() => Get.toNamed(Routes.addCard);

  void confirmPayment() {
    if (selectedMethod.value == 'Card') {
      Get.toNamed(Routes.addCard);
    } else {
      Get.toNamed(Routes.paymentSuccess);
    }
  }
}
