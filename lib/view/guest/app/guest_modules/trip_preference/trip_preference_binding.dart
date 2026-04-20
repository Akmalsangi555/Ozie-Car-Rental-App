import 'package:get/get.dart';
import 'trip_preference_controller.dart';
class TripPreferenceBinding extends Bindings {
  @override
  void dependencies() => Get.lazyPut<TripPreferenceController>(() => TripPreferenceController());
}
