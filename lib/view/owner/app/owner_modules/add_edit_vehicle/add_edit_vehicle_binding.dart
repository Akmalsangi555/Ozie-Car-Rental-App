import 'package:get/get.dart';
import 'add_edit_vehicle_controller.dart';

class AddEditVehicleBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<AddEditVehicleController>(() => AddEditVehicleController());
  }
}
