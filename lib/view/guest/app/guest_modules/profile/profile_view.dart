import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:get/get.dart';
import 'package:ozie_solution_ui/app/color/app_colors.dart';
import 'package:ozie_solution_ui/app/theme/app_text_styles.dart';
import 'package:ozie_solution_ui/app/utils/constant_images.dart';
import 'package:ozie_solution_ui/app/utils/svg.dart';
import 'profile_controller.dart';

class ProfileView extends GetView<ProfileController> {
  const ProfileView({super.key});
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
          child: SingleChildScrollView(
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
                            'Profile',
                            style: AppTextStyles.heading3,
                          ),
                        ),
                      ),
                      const SizedBox(width: 40),
                    ],
                  ),
                ),
                const SizedBox(height: 20),
                // Avatar
                Column(
                  children: [
                    Image.asset(ConstantImages.userIconImage,
                      // color: AppColors.black,
                      width: 120,
                      height: 120,
                    ),
                    const SizedBox(height: 12),
                    Text('John Doe',
                        style: AppTextStyles.bodyMedium.copyWith(
                          color: AppColors.textColorBlack,
                          fontWeight: FontWeight.w600
                        ),),
                    Text('johndoe@gmail.com',
                        style: AppTextStyles.bodyMedium.copyWith(
                            color: AppColors.textColorBlack.withValues(alpha: 0.5),
                            fontWeight: FontWeight.w400
                        ),),
                  ],
                ),
                const SizedBox(height: 30),
                // Menu items
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 20),
                  child: Column(
                    children: [
                      _menuItem(SvgPath.editProfileIcon, 'Edit Profile',
                          controller.goToEditProfile),
                      _menuItem(SvgPath.paymentMethodsIcon, 'Payment Methods',
                          controller.goToPaymentMethods),
                      _menuItem(SvgPath.myBookingsIcon, 'My Bookings',
                          controller.goToMyBookings),
                      _menuItem(SvgPath.notificationsIcon, 'Notifications',
                          controller.goToNotifications),
                      _menuItem(SvgPath.settingsIcon, 'Settings', () {}),
                      _menuItem(SvgPath.logoutIcon, 'Logout', controller.logout,
                          isDestructive: true, isLast: true),
                    ],
                  ),
                ),
                const SizedBox(height: 100),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _menuItem(String svgIcon, String label, VoidCallback onTap,
          {bool isDestructive = false, bool isLast = false}) =>
      GestureDetector(
        onTap: onTap,
        child: Container(
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 16),
          decoration: BoxDecoration(
            border: isLast ? null :
            Border(bottom: BorderSide(color: AppColors.textColorBlack.withValues(alpha: 0.15))),
          ),
          child: Row(
            children: [
              SvgPicture.string(
                svgIcon,
                width: 20,
                height: 20,
                colorFilter: ColorFilter.mode(
                  AppColors.textColorBlack.withValues(alpha: 0.5),
                  BlendMode.srcIn,
                ),
              ),
              const SizedBox(width: 14),
              Expanded(
                  child: Text(label,
                      style: TextStyle(
                          fontSize: 14,
                          color: AppColors.textDark,
                          fontWeight: FontWeight.w500))),
              Icon(Icons.chevron_right,
                  size: 18,
                  color: AppColors.primaryColor),
            ],
          ),
        ),
      );
}
