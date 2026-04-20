import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:get/get.dart';
import 'package:ozie_solution_ui/app/color/app_colors.dart';
import 'package:ozie_solution_ui/app/theme/app_text_styles.dart';
import 'package:ozie_solution_ui/app/utils/constant_images.dart';
import 'package:ozie_solution_ui/app/utils/svg.dart';
import 'package:ozie_solution_ui/app/widgets/primary_button.dart';
import 'trip_management_controller.dart';

class TripManagementView extends GetView<TripManagementController> {
  const TripManagementView({super.key});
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
                        child: const Icon(
                          Icons.arrow_back_ios_new,
                          size: 16,
                          color: AppColors.black,
                        ),
                      ),
                    ),
                    const Expanded(
                      child: Center(
                        child: Text(
                          'Trip Management',
                          style: AppTextStyles.heading3,
                        ),
                      ),
                    ),
                    const SizedBox(width: 40),
                  ],
                ),
              ),
              const SizedBox(height: 16),
              // Tabs
              Obx(
                () => Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 16),
                  child: Row(
                    children: controller.tabs.asMap().entries.expand((e) {
                      final isActive = e.key == controller.selectedTab.value;

                      return [
                        Expanded(
                          child: GestureDetector(
                            onTap: () => controller.selectTab(e.key),
                            child: Container(
                              padding: const EdgeInsets.symmetric(vertical: 10),
                              decoration: BoxDecoration(
                                color: isActive ?
                                AppColors.primary : AppColors.textColorWhite,
                                borderRadius: BorderRadius.circular(10)
                              ),

                              child: Center(
                                child: Text(
                                  e.value,
                                  style: AppTextStyles.bodyLarge.copyWith(
                                    color: isActive
                                        ? AppColors.textColorWhite
                                        : AppColors.textColorBlack,
                                  ),
                                ),
                              ),
                            ),
                          ),
                        ),

                        // 👇 Add divider except last item
                        if (e.key != controller.tabs.length - 1)
                          Container(
                            width: 1,
                            height: 30,
                            color: AppColors.textColorBlack.withValues(alpha: 0.2),
                          ),
                      ];
                    }).toList(),
                  ),
                  // Row(
                  //   children: controller.tabs.asMap().entries.map((e) {
                  //     final isActive = e.key == controller.selectedTab.value;
                  //     return Expanded(
                  //       child: GestureDetector(
                  //         onTap: () => controller.selectTab(e.key),
                  //         child: Container(
                  //           // margin: const EdgeInsets.symmetric(horizontal: 4),
                  //           padding: const EdgeInsets.symmetric(vertical: 10),
                  //           decoration: BoxDecoration(
                  //             color: isActive ?
                  //             AppColors.primary : AppColors.textColorWhite,
                  //             borderRadius: BorderRadius.circular(1),
                  //           ),
                  //           child: Center(
                  //             child: Text(
                  //               e.value,
                  //               style: AppTextStyles.bodyLarge.copyWith(
                  //                   color: isActive ? AppColors.textColorWhite : AppColors.textColorBlack),
                  //             ),
                  //           ),
                  //         ),
                  //       ),
                  //     );
                  //   }).toList(),
                  // ),
                ),
              ),
              const SizedBox(height: 16),
              Expanded(
                child: Obx(
                  () => controller.selectedTab.value == 2
                      ? const Center(
                          child: Text(
                            'No recent trips',
                            style: TextStyle(color: AppColors.textLight),
                          ),
                        )
                      : ListView(
                          padding: const EdgeInsets.symmetric(horizontal: 16),
                          children: [
                            _bookingCard(
                              context,
                              controller.selectedTab.value == 1,
                            ),
                          ],
                        ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _bookingCard(BuildContext ctx, bool isActive) => Container(
    padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 15),
    decoration: BoxDecoration(
      color: Colors.white,
      borderRadius: BorderRadius.circular(16),
      boxShadow: [BoxShadow(color: AppColors.shadow, blurRadius: 12)],
    ),
    child: Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            Image.asset(ConstantImages.userIconImage, height: 60, width: 60),
            // const CircleAvatar(radius: 20, backgroundColor: AppColors.inputBg,
            //   child: Icon(Icons.person, color: AppColors.textMedium)),
            const SizedBox(width: 10),
            Text(
              'Ayesha K.',
              style: AppTextStyles.subtitle.copyWith(
                color: AppColors.textColorBlack,
                fontWeight: FontWeight.w600,
              ),
            ),
          ],
        ),
        // const SizedBox(height: 12),
        Divider(color: AppColors.textColorBlack.withValues(alpha: 0.1)),
        const SizedBox(height: 12),
        _bookingRow(SvgPath.vehicleIcon, 'Vehicle', 'BMW X5'),
        const SizedBox(height: 6),
        _bookingRow(
          SvgPath.pickUpLocationIcon,
          'Pickup Location',
          '123 Main Street, San Francisco',
        ),
        const SizedBox(height: 6),
        _bookingRow(SvgPath.pickUpTimeIcon, 'Pickup Time', '10:00 AM'),
        const SizedBox(height: 6),
        _bookingRow(
          SvgPath.pickUpTimeIcon,
          'Booking Dates',
          'March 5, 2026 – March 8, 2025',
        ),
        const SizedBox(height: 14),
        Divider(color: AppColors.textColorBlack.withValues(alpha: 0.1)),
        const SizedBox(height: 14),
        OutlinedButton(
          onPressed: () {},
          style: OutlinedButton.styleFrom(
            side: const BorderSide(color: AppColors.divider),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(30),
            ),
          ),
          child: const SizedBox(
            height: 45,
            width: double.infinity,
            child: Center(
              child: Text(
                'Message Guest',
                style: TextStyle(color: AppColors.textMedium),
              ),
            ),
          ),
        ),
        const SizedBox(height: 8),
        PrimaryButton(
          label: isActive ? 'Start Check-Out' : 'Start Check-In',
          onTap: isActive ? controller.goToCheckOut : controller.goToCheckIn,
        ),
      ],
    ),
  );

  Widget _bookingRow(String svgIcon, String label, String value) =>
      Padding(
        padding: const EdgeInsets.symmetric(vertical: 10),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            SvgPicture.string(
              svgIcon,
              width: 32,
              height: 32,
              colorFilter: ColorFilter.mode(AppColors.textLight, BlendMode.srcIn),
            ),
        // const SizedBox(width: 8),
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 10),
          child: Container(
            height: 40, width: 1.5,
            decoration: BoxDecoration(
              color: AppColors.textColorBlack.withValues(alpha: 0.15)
            ),
          ),
        ),
        // VerticalDivider(color: AppColors.textColorBlack.withValues(alpha: 0.1)),
        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              label,
              style: AppTextStyles.bodyMedium.copyWith(color: AppColors.textColorBlack.withValues(alpha: 0.5)),
            ),
            Text(
              value,
              style: AppTextStyles.bodyMedium.copyWith(color: AppColors.textColorBlack),
            ),
          ],
        ),
            ],
          ),
      );
}
