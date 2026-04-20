import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:ozie_solution_ui/app/color/app_colors.dart';
import 'package:ozie_solution_ui/app/utils/constant_images.dart';
import 'package:ozie_solution_ui/app/widgets/round_button.dart';
import 'payment_methods_controller.dart';
import '../../../../../app/widgets/primary_button.dart';

class PaymentMethodsView extends GetView<PaymentMethodsController> {
  const PaymentMethodsView({super.key});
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
                          'Payment Methods',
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
              child: Obx(() => SingleChildScrollView(
                padding: const EdgeInsets.fromLTRB(20, 16, 20, 100),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text('Cash', style: TextStyle(fontSize: 15, fontWeight: FontWeight.bold, color: AppColors.textDark)),
                    const SizedBox(height: 12),
                    _methodTile('Cash', Icons.money_outlined, controller),
                    const SizedBox(height: 24),
                    const Text('Wallet', style: TextStyle(fontSize: 15, fontWeight: FontWeight.bold, color: AppColors.textDark)),
                    const SizedBox(height: 12),
                    _methodTile('Wallet', Icons.account_balance_wallet_outlined, controller),
                    const SizedBox(height: 24),
                    const Text('Credit & Debit Card', style: TextStyle(fontSize: 15, fontWeight: FontWeight.bold, color: AppColors.textDark)),
                    const SizedBox(height: 12),
                    GestureDetector(
                      onTap: controller.goToAddCard,
                      child: Container(
                        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 16),
                        decoration: BoxDecoration(
                          color: Colors.white,
                          borderRadius: BorderRadius.circular(16),
                          border: Border.all(color: Colors.grey.shade100),
                          boxShadow: [
                            BoxShadow(
                              color: Colors.black.withOpacity(0.02),
                              blurRadius: 10,
                              offset: const Offset(0, 4),
                            ),
                          ],
                        ),
                        child: Row(
                          children: [
                            const Icon(Icons.credit_card_outlined, size: 22, color: Colors.grey),
                            const SizedBox(width: 12),
                            const Expanded(child: Text('Add Card', style: TextStyle(fontSize: 14, color: Colors.grey, fontWeight: FontWeight.w500))),
                            Icon(Icons.chevron_right, color: Colors.orange.shade800, size: 20),
                          ],
                        ),
                      ),
                    ),
                    const SizedBox(height: 24),
                    const Text('More Payment Options', style: TextStyle(fontSize: 15, fontWeight: FontWeight.bold, color: AppColors.textDark)),
                    const SizedBox(height: 12),
                    _methodTile('Paypal', Icons.paypal_outlined, controller),
                    const SizedBox(height: 12),
                    _methodTile('Apple Pay', Icons.apple, controller),
                  ],
                ),
              )),
            ),
            RoundButton(
              title: 'Confirm Payment',
              onPressed: controller.confirmPayment,
            ),
            const SizedBox(height: 60),
          ],
        ),
      ),
    );
  }

  Widget _methodTile(String method, IconData icon, PaymentMethodsController ctrl) {
    final isSelected = ctrl.selectedMethod.value == method;
    return GestureDetector(
      onTap: () => ctrl.selectMethod(method),
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 16),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(16),
          border: Border.all(color: isSelected ? AppColors.primaryColor : Colors.grey.shade100),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(isSelected ? 0.05 : 0.02),
              blurRadius: 10,
              offset: const Offset(0, 4),
            ),
          ],
        ),
        child: Row(
          children: [
            Icon(icon, size: 22, color: isSelected ? AppColors.primaryColor : Colors.grey),
            const SizedBox(width: 12),
            Expanded(
              child: Text(
                method, 
                style: TextStyle(
                  fontSize: 14, 
                  color: isSelected ? Colors.black : Colors.grey.shade600, 
                  fontWeight: isSelected ? FontWeight.bold : FontWeight.w500
                )
              )
            ),
            if (isSelected)
              const Icon(Icons.check_circle, color: AppColors.primaryColor, size: 20)
            else
              Container(
                width: 20,
                height: 20,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  border: Border.all(color: Colors.grey.shade300),
                ),
              ),
          ],
        ),
      ),
    );
  }
}
