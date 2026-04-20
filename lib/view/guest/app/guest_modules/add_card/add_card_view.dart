import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:ozie_solution_ui/app/color/app_colors.dart';
import 'package:ozie_solution_ui/app/utils/constant_images.dart';
import 'package:ozie_solution_ui/app/widgets/app_input.dart';
import 'package:ozie_solution_ui/app/widgets/primary_button.dart';
import 'package:ozie_solution_ui/app/widgets/round_button.dart';
import 'add_card_controller.dart';

class AddCardView extends GetView<AddCardController> {
  const AddCardView({super.key});
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        width: double.infinity,
        height: double.infinity,
        decoration: BoxDecoration(
          image: DecorationImage(
            image: AssetImage(ConstantImages.bgImage),
            fit: BoxFit.cover,
          ),
        ),
        child: Column(
          children: [
            // Custom App Bar
            SafeArea(
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
                child: Row(
                  children: [
                    GestureDetector(
                      onTap: () => Get.back(),
                      child: Container(
                        padding: const EdgeInsets.all(8),
                        decoration: BoxDecoration(
                          color: Colors.white,
                          shape: BoxShape.circle,
                          border: Border.all(color: AppColors.divider),
                        ),
                        child: const Icon(Icons.arrow_back_ios_new, size: 16, color: AppColors.black),
                      ),
                    ),
                    const Expanded(
                      child: Center(
                        child: Text(
                          'Add Card',
                          style: TextStyle(
                            fontSize: 18,
                            fontWeight: FontWeight.w600,
                            color: AppColors.textDark,
                          ),
                        ),
                      ),
                    ),
                    const SizedBox(width: 40),
                  ],
                ),
              ),
            ),

            Expanded(
              child: SingleChildScrollView(
                padding: const EdgeInsets.fromLTRB(20, 16, 20, 100),
                child: Column(
                  children: [
                    // Card visual
                    Container(
                      height: 200,
                      decoration: BoxDecoration(
                        gradient: const LinearGradient(
                          begin: Alignment.topLeft, end: Alignment.bottomRight,
                          colors: [Color(0xFFFF8C60), Color(0xFFFF5722)],
                        ),
                        borderRadius: BorderRadius.circular(24),
                        boxShadow: [
                          BoxShadow(
                            color: Colors.orange.withOpacity(0.3),
                            blurRadius: 20,
                            offset: const Offset(0, 10),
                          ),
                        ],
                      ),
                      padding: const EdgeInsets.all(24),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          const Row(
                            mainAxisAlignment: MainAxisAlignment.end,
                            children: [
                              Text('VISA', style: TextStyle(color: Colors.white, fontSize: 24, fontWeight: FontWeight.bold, fontStyle: FontStyle.italic)),
                            ],
                          ),
                          const Spacer(),
                          const Text('4716 9627 1635 8047',
                            style: TextStyle(color: Colors.white, fontSize: 22, fontWeight: FontWeight.w600, letterSpacing: 2)),
                          const SizedBox(height: 24),
                          const Row(
                            children: [
                              Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text('Card holder name', style: TextStyle(color: Colors.white70, fontSize: 11)),
                                  Text('Esther Howard', style: TextStyle(color: Colors.white, fontSize: 14, fontWeight: FontWeight.w600)),
                                ],
                              ),
                              SizedBox(width: 40),
                              Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text('Expiry Date', style: TextStyle(color: Colors.white70, fontSize: 11)),
                                  Text('02/30', style: TextStyle(color: Colors.white, fontSize: 14, fontWeight: FontWeight.w600)),
                                ],
                              ),
                            ],
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(height: 32),
                    AppInput(label: 'Card Holder Name', hint: 'Esther Howard', controller: controller.nameCtrl),
                    const SizedBox(height: 16),
                    AppInput(label: 'Card Number', hint: '4716 9627 1635 8047', controller: controller.numberCtrl, keyboardType: TextInputType.number),
                    const SizedBox(height: 16),
                    Row(
                      children: [
                        Expanded(child: AppInput(label: 'Expiry Date', hint: '02/30', controller: controller.expiryCtrl)),
                        const SizedBox(width: 16),
                        Expanded(child: AppInput(label: 'CVV', hint: '000', controller: controller.cvvCtrl, obscureText: true)),
                      ],
                    ),
                    const SizedBox(height: 20),
                    Obx(() => GestureDetector(
                      onTap: () => controller.saveCard.value = !controller.saveCard.value,
                      child: Row(
                        children: [
                          Container(
                            width: 22, height: 22,
                            decoration: BoxDecoration(
                              color: controller.saveCard.value ? AppColors.primaryColor : Colors.white,
                              border: Border.all(color: controller.saveCard.value ? AppColors.primaryColor : Colors.grey.shade300),
                              borderRadius: BorderRadius.circular(6),
                            ),
                            child: controller.saveCard.value ? const Icon(Icons.check, size: 16, color: Colors.white) : null,
                          ),
                          const SizedBox(width: 12),
                          const Text('Save Card', style: TextStyle(fontSize: 14, color: Colors.black87, fontWeight: FontWeight.w500)),
                        ],
                      ),
                    )),
                  ],
                ),
              ),
            ),
            RoundButton(
              title: 'Add Card',
              onPressed: controller.addCard,
            ),
            const SizedBox(height: 60),
          ],
        ),
      ),
      // bottomSheet: Container(
      //   padding: const EdgeInsets.fromLTRB(20, 12, 20, 28),
      //   decoration: const BoxDecoration(
      //     color: Colors.transparent,
      //   ),
      //   child: PrimaryButton(label: 'Add Card', onTap: controller.addCard),
      // ),
    );
  }
}
