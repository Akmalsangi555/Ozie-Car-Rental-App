import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:ozie_solution_ui/app/routes/app_routes.dart';
import 'package:ozie_solution_ui/view/guest/app/guest_modules/filter/filter_bottom_sheet.dart';
import 'package:ozie_solution_ui/view/guest/app/guest_modules/filter/filter_controller.dart';
import '../../../../../data/models/car_model.dart';

class HomeController extends GetxController {
  final selectedBrand = 'All Cars'.obs;
  final searchQuery = ''.obs;
  final brands = ['All Cars', 'BMW', 'Honda', 'Suzuki', 'Mazda'];

  List<CarModel> get popularCars => MockCars.all;

  List<CarModel> get filteredCars {
    if (selectedBrand.value == 'All Cars') return popularCars;
    return popularCars.where((c) => c.brand == selectedBrand.value).toList();
  }

  void selectBrand(String brand) => selectedBrand.value = brand;

  void goToFilter() {
    Get.lazyPut(() => FilterController());
    Get.bottomSheet(
      const FilterBottomSheet(),
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
    );
  }

  void goToCarDetail(CarModel car) =>
      Get.toNamed(Routes.carDetail, arguments: car);

  void goToSearchResult(String query) =>
      Get.toNamed(Routes.searchResult, arguments: query);
}
