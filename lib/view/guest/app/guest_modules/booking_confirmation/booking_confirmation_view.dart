import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:ozie_solution_ui/app/color/app_colors.dart';
import 'package:ozie_solution_ui/app/utils/constant_images.dart';
import 'booking_confirmation_controller.dart';
import '../../../../../app/widgets/app_input.dart';
import '../../../../../app/widgets/primary_button.dart';

class BookingConfirmationView extends GetView<BookingConfirmationController> {
  const BookingConfirmationView({super.key});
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
                          'Confirm Your Booking',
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
                padding: const EdgeInsets.fromLTRB(20, 8, 20, 100),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text('Your Information Details',
                      style: TextStyle(fontSize: 15, fontWeight: FontWeight.w600, color: AppColors.textDark)),
                    const SizedBox(height: 16),
                    AppInput(label: 'Name', hint: 'John Doe', controller: controller.nameCtrl),
                    const SizedBox(height: 14),
                    AppInput(label: 'Email', hint: 'example@gmail.com', controller: controller.emailCtrl),
                    const SizedBox(height: 14),
                    AppInput(label: 'Address', hint: 'Address', controller: controller.addressCtrl),
                    const SizedBox(height: 14),
                    AppInput(label: 'Gender', hint: 'Male', controller: controller.genderCtrl),
                    const SizedBox(height: 14),
                    AppInput(label: 'Phone Number', hint: '+1 (208) 555-012', controller: controller.phoneCtrl, keyboardType: TextInputType.phone),
                    const SizedBox(height: 14),
                    AppInput(label: 'Country', hint: 'United States', controller: controller.countryCtrl),
                    const SizedBox(height: 20),
                    PrimaryButton(
                      label: 'Continue',
                      trailing: const Text(
                        '  \$45 / day',
                        style: TextStyle(
                          color: Colors.white,
                          fontWeight: FontWeight.w600,
                          fontSize: 16,
                        ),
                      ),
                      onTap: controller.continueToSummary,
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
