import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:ozie_solution_ui/app/routes/app_routes.dart';

class BookingConfirmationController extends GetxController {
  final nameCtrl = TextEditingController(text: 'John Doe');
  final emailCtrl = TextEditingController(text: 'example@gmail.com');
  final addressCtrl = TextEditingController(text: 'Address');
  final genderCtrl = TextEditingController(text: 'Male');
  final phoneCtrl = TextEditingController(text: '+1 (208) 555-012');
  final countryCtrl = TextEditingController(text: 'United States');

  @override
  void onClose() {
    nameCtrl.dispose(); emailCtrl.dispose(); addressCtrl.dispose();
    genderCtrl.dispose(); phoneCtrl.dispose(); countryCtrl.dispose();
    super.onClose();
  }

  void continueToSummary() => Get.toNamed(Routes.reviewSummary);
}
