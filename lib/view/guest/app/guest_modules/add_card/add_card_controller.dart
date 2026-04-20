import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:ozie_solution_ui/app/routes/app_routes.dart';

class AddCardController extends GetxController {
  final nameCtrl = TextEditingController(text: 'Esther Howard');
  final numberCtrl = TextEditingController(text: '4716 9627 1635 8047');
  final expiryCtrl = TextEditingController(text: '02/30');
  final cvvCtrl = TextEditingController();
  final saveCard = true.obs;

  @override
  void onClose() {
    nameCtrl.dispose(); numberCtrl.dispose(); expiryCtrl.dispose(); cvvCtrl.dispose();
    super.onClose();
  }

  void addCard() => Get.toNamed(Routes.paymentSuccess);
}
