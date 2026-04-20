import 'package:get/get.dart';
import 'package:ozie_solution_ui/app/routes/app_routes.dart';

class ReviewSummaryController extends GetxController {
  void continueToPayment() => Get.toNamed(Routes.paymentMethods);
}
