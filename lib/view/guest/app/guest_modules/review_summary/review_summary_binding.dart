import 'package:get/get.dart';
import 'review_summary_controller.dart';
class ReviewSummaryBinding extends Bindings {
  @override
  void dependencies() => Get.lazyPut<ReviewSummaryController>(() => ReviewSummaryController());
}
