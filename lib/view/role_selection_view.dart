import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:ozie_solution_ui/app/color/app_colors.dart';
import 'package:ozie_solution_ui/app/routes/app_routes.dart';
import 'package:ozie_solution_ui/app/theme/app_text_styles.dart';
import 'package:ozie_solution_ui/app/utils/constant_images.dart';
import 'package:ozie_solution_ui/app/widgets/round_button.dart';

class RoleSelectionView extends StatefulWidget {
  const RoleSelectionView({super.key});

  @override
  State<RoleSelectionView> createState() => _RoleSelectionViewState();
}

class _RoleSelectionViewState extends State<RoleSelectionView> {
  String selectedRole = "renter";

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;
    final height = size.height;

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
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 0.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  SizedBox(height: height * 0.12),

                  // Car Image
                  Center(
                    child: Image.asset(
                      ConstantImages.carImage,
                      height: height * 0.38,
                      fit: BoxFit.contain,
                    ),
                  ),

                  SizedBox(height: height * 0.05),

                  // Title
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 24.0),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          "Select Your Role",
                          style: AppTextStyles.heading1.copyWith(
                            color: AppColors.textColorBlack,
                              fontWeight: FontWeight.w400
                          ),
                        ),
                        const SizedBox(height: 8),

                        Text(
                          "Choose how you want to use the app",
                          style: AppTextStyles.subtitle.copyWith(
                            color: AppColors.textColorBlack,
                          ),
                        ),

                        SizedBox(height: height * 0.01),

                        // Role Options (Minimized spacing)
                        _buildRoleOption(
                          title: "I want to rent a car",
                          value: "renter",
                          groupValue: selectedRole,
                          onChanged: (value) {
                            setState(() {
                              selectedRole = value!;
                            });
                          },
                        ),

                        const SizedBox(height: 0), // Small gap between options

                        _buildRoleOption(
                          title: "I want to list my car and earn",
                          value: "owner",
                          groupValue: selectedRole,
                          onChanged: (value) {
                            setState(() {
                              selectedRole = value!;
                            });
                          },
                        ),

                        SizedBox(height: height * 0.04),

                        // Continue Button using RoundButton
                        RoundButton(
                          title: 'Continue',
                          onPressed: () {
                            if (selectedRole == "renter") {
                              Get.toNamed(Routes.guestLoginScreen);
                              // Get.snackbar(
                              //   "Coming Soon",
                              //   "Guest / Renter flow is under development",
                              //   backgroundColor: AppColors.primaryColor,
                              //   colorText: Colors.white,
                              //   snackPosition: SnackPosition.BOTTOM,
                              // );
                            } else {
                              Get.toNamed(Routes.ownerLoginScreen);
                              // Get.snackbar(
                              //   "Coming Soon",
                              //   "Owner flow is under development",
                              //   backgroundColor: AppColors.primaryColor,
                              //   colorText: Colors.white,
                              //   snackPosition: SnackPosition.BOTTOM,
                              // );
                            }
                          },
                        ),

                        SizedBox(height: height * 0.06),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildRoleOption({
    required String title,
    required String value,
    required String groupValue,
    required ValueChanged<String?> onChanged,
  }) {
    return RadioListTile<String>(
      title: Text(
        title,
        style: AppTextStyles.bodyLarge.copyWith(
          color: AppColors.textColorBlack,
        ),
      ),
      value: value,
      groupValue: groupValue,
      activeColor: AppColors.primaryColor,
      contentPadding: const EdgeInsets.symmetric(horizontal: 0, vertical: 0),
      dense: true,
      visualDensity: const VisualDensity(horizontal: -4, vertical: -4),
      onChanged: onChanged,
      materialTapTargetSize: MaterialTapTargetSize.shrinkWrap,
    );
  }
}
