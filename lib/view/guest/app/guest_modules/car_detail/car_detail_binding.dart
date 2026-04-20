import 'package:get/get.dart';
import 'car_detail_controller.dart';
class CarDetailBinding extends Bindings {
  @override
  void dependencies() => Get.lazyPut<CarDetailController>(() => CarDetailController());
}
