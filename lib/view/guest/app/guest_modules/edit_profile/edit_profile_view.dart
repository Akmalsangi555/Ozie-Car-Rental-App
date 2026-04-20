import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:ozie_solution_ui/app/color/app_colors.dart';
import 'package:ozie_solution_ui/app/theme/app_text_styles.dart';
import 'package:ozie_solution_ui/app/utils/constant_images.dart';
import 'package:ozie_solution_ui/app/widgets/round_button.dart';
import 'edit_profile_controller.dart';
import '../../../../../app/widgets/app_input.dart';

class EditProfileView extends GetView<EditProfileController> {
  const EditProfileView({super.key});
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
                          'Edit Profile',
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
                  child: Column(
                    children: [
                      // Avatar
                      Stack(
                        children: [
                          Image.asset(
                            ConstantImages.userIconImage,
                            width: 120,
                            height: 120,
                          ),
                          Positioned(
                            bottom: 0,
                            right: 0,
                            child: Container(
                              width: 32,
                              height: 32,
                              decoration: const BoxDecoration(
                                color: AppColors.primaryColor,
                                shape: BoxShape.circle,
                              ),
                              child: const Icon(
                                Icons.camera_alt_outlined,
                                size: 18,
                                color: Colors.white,
                              ),
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 32),
                      AppInput(
                        label: 'Name',
                        hint: 'John Doe',
                        controller: controller.nameCtrl,
                      ),
                      const SizedBox(height: 16),
                      AppInput(
                        label: 'Email',
                        hint: 'example@gmail.com',
                        controller: controller.emailCtrl,
                      ),
                      const SizedBox(height: 16),
                      AppInput(
                        label: 'Address',
                        hint: 'Address',
                        controller: controller.addressCtrl,
                      ),
                      const SizedBox(height: 16),
                      AppInput(
                        label: 'Gender',
                        hint: 'Male',
                        controller: controller.genderCtrl,
                      ),
                      const SizedBox(height: 16),
                      AppInput(
                        label: 'Phone Number',
                        hint: '+1 (208) 555-012',
                        controller: controller.phoneCtrl,
                        keyboardType: TextInputType.phone,
                      ),
                      const SizedBox(height: 16),
                      AppInput(
                        label: 'Country',
                        hint: 'United States',
                        controller: controller.countryCtrl,
                      ),
                      const SizedBox(height: 60),
                      RoundButton(title: 'Save', onPressed: controller.save),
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
}
