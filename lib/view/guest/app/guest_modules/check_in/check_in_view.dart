import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:ozie_solution_ui/app/color/app_colors.dart';
import 'package:ozie_solution_ui/app/theme/app_text_styles.dart';
import 'package:ozie_solution_ui/app/utils/constant_images.dart';
import 'package:ozie_solution_ui/app/widgets/round_button.dart';
import 'check_in_controller.dart';

class CheckInView extends GetView<CheckInController> {
  const CheckInView({super.key});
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
        child: SafeArea(
          child: Column(
            children: [
              // Header
              Padding(
                padding: const EdgeInsets.fromLTRB(16, 16, 16, 12),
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
                        child: const Icon(Icons.arrow_back_ios_new,
                            size: 16, color: AppColors.black),
                      ),
                    ),
                    const Expanded(
                      child: Center(
                        child: Text(
                          'Check-In Details',
                          style: AppTextStyles.heading3,
                        ),
                      ),
                    ),
                    const SizedBox(width: 40),
                  ],
                ),
              ),
              Expanded(
                child: SingleChildScrollView(
                  padding: const EdgeInsets.fromLTRB(20, 16, 20, 100),
                  child: Container(
                    padding: EdgeInsets.all(16),
                    decoration: BoxDecoration(
                        color: AppColors.textColorWhite,
                        borderRadius: BorderRadius.circular(10)
                    ),

                    child: Obx(() => Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text('Check-In Details',
                            style: AppTextStyles.subtitle.copyWith( fontSize: 20,
                                fontWeight: FontWeight.w600)),
                        const SizedBox(height: 4),
                        Text('Review the vehicle condition before the trip ends.',
                            style: AppTextStyles.bodyLarge.copyWith(color: AppColors.textColorBlack)),
                        const SizedBox(height: 20),
                        Row(
                          children: [
                            Expanded(child: _infoBox('Fuel Level', controller.fuelLevel.value)),
                            const SizedBox(width: 12),
                            Expanded(child: _infoBox('Odometer Reading', controller.odometer.value)),
                          ],
                        ),
                        const SizedBox(height: 20),
                        Container(
                            padding: EdgeInsets.all(16),
                            decoration: BoxDecoration(
                                color: AppColors.textColorWhite,
                                borderRadius: BorderRadius.circular(10),
                                border: Border.all(color: AppColors.textColorBlack.withValues(alpha: 0.15))
                            ),
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text('Uploaded Return Photos', style: AppTextStyles.bodyMedium.copyWith(fontWeight: FontWeight.w500)),

                                const SizedBox(height: 12),
                                GridView.count(
                                  shrinkWrap: true,
                                  physics: const NeverScrollableScrollPhysics(),
                                  crossAxisCount: 2,
                                  crossAxisSpacing: 12,
                                  mainAxisSpacing: 12,
                                  childAspectRatio: 1.5,
                                  children: const [
                                    _PhotoSlot(label: 'Front View'),
                                    _PhotoSlot(label: 'Back View'),
                                    _PhotoSlot(label: 'Front Interior'),
                                    _PhotoSlot(label: 'Back Interior'),
                                  ],
                                ),
                              ],
                            )),

                        const SizedBox(height: 20),
                        Container(
                            padding: EdgeInsets.all(10),
                            decoration: BoxDecoration(
                                color: AppColors.textColorWhite,
                                borderRadius: BorderRadius.circular(10),
                                border: Border.all(color: AppColors.textColorBlack.withValues(alpha: 0.15))
                            ),
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text('Guest Notes', style: AppTextStyles.bodyMedium.copyWith(fontWeight: FontWeight.w500)),

                                const SizedBox(height: 8),
                                Text(controller.guestNotes.value,
                                    style: AppTextStyles.bodyMedium.copyWith(color: AppColors.textMedium)),
                              ],
                            )),

                      ],
                    )),
                  ),
                ),
              ),
              RoundButton(title: 'Confirm Check-In', onPressed: controller.confirmCheckIn),
              const SizedBox(height: 10),
            ],
          ),
        ),
      ),
    );
  }

  Widget _infoBox(String label, String value) => Container(
    padding: const EdgeInsets.all(14),
    decoration: BoxDecoration(
      color: Colors.white.withValues(alpha: 0.5),
      border: Border.all(color: AppColors.textColorBlack.withValues(alpha: 0.15)),
      borderRadius: BorderRadius.circular(10),
    ),
    child: Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(label, style: AppTextStyles.bodySmall.copyWith(color: AppColors.textColorBlack)),
        const SizedBox(height: 4),
        Text(value, style: AppTextStyles.bodyMedium.copyWith(fontWeight: FontWeight.w600)),
      ],
    ),
  );
}

class _PhotoSlot extends StatelessWidget {
  final String label;
  const _PhotoSlot({required this.label});
  @override
  Widget build(BuildContext context) => Container(
    decoration: BoxDecoration(
      border: Border.all(color: AppColors.textColorBlack.withValues(alpha: 0.15)),
      borderRadius: BorderRadius.circular(10),
    ),
    child: Center(
        child: Text(label, style:
        AppTextStyles.bodySmall.copyWith(color: AppColors.textColorBlack)
        ),
    ),
  );
}
