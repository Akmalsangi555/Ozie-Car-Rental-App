import 'package:flutter/material.dart';
import 'package:get/get.dart';

class EditProfileController extends GetxController {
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

  void save() {
    Get.back();
    Get.snackbar('Success', 'Profile updated successfully', snackPosition: SnackPosition.TOP);
  }
}
