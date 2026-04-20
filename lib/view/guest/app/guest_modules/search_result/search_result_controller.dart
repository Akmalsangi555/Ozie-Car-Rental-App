import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:ozie_solution_ui/app/routes/app_routes.dart';
import 'package:ozie_solution_ui/data/models/car_model.dart';
import 'package:ozie_solution_ui/view/guest/app/guest_modules/filter/filter_bottom_sheet.dart';
import 'package:ozie_solution_ui/view/guest/app/guest_modules/filter/filter_controller.dart';

class SearchResultController extends GetxController {
  final query = ''.obs;
  List<CarModel> get results => MockCars.all;

  @override
  void onInit() {
    super.onInit();
    query.value = Get.arguments?.toString() ?? 'Sedan';
  }

  void goToCarDetail(CarModel car) => Get.toNamed(Routes.carDetail, arguments: car);
  void goToFilter() {
    Get.lazyPut(() => FilterController());
    Get.bottomSheet(
      const FilterBottomSheet(),
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
    );
  }
}
