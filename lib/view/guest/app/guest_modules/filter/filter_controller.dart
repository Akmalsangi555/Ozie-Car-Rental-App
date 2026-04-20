import 'package:flutter/material.dart';
import 'package:get/get.dart';

class FilterController extends GetxController {
  final selectedBrand = 'All Cars'.obs;
  final selectedCondition = 'All'.obs;
  final priceRange = const RangeValues(200, 1000).obs;
  final sortBy = 'Popular'.obs;
  final selectedRating = 'All'.obs;
  final brands = ['All Cars', 'BMW', 'Honda', 'Suzuki', 'Mazda'];
  final conditions = ['All', 'New', 'Used'];
  final sortOptions = ['Popular', 'Most Recent', 'Price High', 'Price Low'];
  final ratings = ['All', '5', '4', '3', '2'];

  void reset() {
    selectedBrand.value = 'All Cars';
    selectedCondition.value = 'All';
    priceRange.value = const RangeValues(200, 1000);
    sortBy.value = 'Popular';
    selectedRating.value = 'All';
  }

  void apply() => Get.back(result: {
    'brand': selectedBrand.value,
    'condition': selectedCondition.value,
    'priceMin': priceRange.value.start,
    'priceMax': priceRange.value.end,
    'sort': sortBy.value,
    'rating': selectedRating.value,
  });
}
