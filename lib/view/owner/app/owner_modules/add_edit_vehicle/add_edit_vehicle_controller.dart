import 'package:flutter/material.dart';
import 'package:get/get.dart';

class AddEditVehicleController extends GetxController {
  final carNameCtrl = TextEditingController();
  final modelYearCtrl = TextEditingController();
  final carTypeCtrl = TextEditingController();
  final transmissionCtrl = TextEditingController();
  final fuelTypeCtrl = TextEditingController();
  final pricePerDayCtrl = TextEditingController();
  final extraMileageCtrl = TextEditingController();

  var isNonSmoking = false.obs;

  void addVehicle() {
    // Implement add vehicle logic
    Get.back();
    Get.snackbar('Success', 'Vehicle added successfully', snackPosition: SnackPosition.TOP);
  }

  @override
  void onClose() {
    carNameCtrl.dispose();
    modelYearCtrl.dispose();
    carTypeCtrl.dispose();
    transmissionCtrl.dispose();
    fuelTypeCtrl.dispose();
    pricePerDayCtrl.dispose();
    extraMileageCtrl.dispose();
    super.onClose();
  }
}
