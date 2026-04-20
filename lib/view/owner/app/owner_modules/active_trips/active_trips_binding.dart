import 'package:get/get.dart';
import 'active_trips_controller.dart';

class ActiveTripsBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<ActiveTripsController>(() => ActiveTripsController());
  }
}
