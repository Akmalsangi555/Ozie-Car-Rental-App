
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:ozie_solution_ui/app/color/app_colors.dart';
import 'package:ozie_solution_ui/app/routes/app_routes.dart';
import 'package:ozie_solution_ui/app/theme/app_text_styles.dart';
import 'package:ozie_solution_ui/app/utils/constant_images.dart';
import 'package:ozie_solution_ui/app/widgets/custom_text_field.dart';
import 'package:ozie_solution_ui/app/widgets/round_button.dart';
import 'package:ozie_solution_ui/viewmodel/guest_auth_controller/guest_auth_controller.dart';

class GuestProfileScreen extends StatefulWidget {
  const GuestProfileScreen({super.key});

  @override
  State<GuestProfileScreen> createState() => _GuestProfileScreenState();
}

class _GuestProfileScreenState extends State<GuestProfileScreen> {
  final TextEditingController nameController = TextEditingController();
  final TextEditingController phoneController = TextEditingController();
  String? selectedGender;
  final controller = Get.put(GuestAuthController());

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
            padding: const EdgeInsets.symmetric(horizontal: 24.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const SizedBox(height: 40),
                Text(
                  "Complete Your Profile",
                  style: AppTextStyles.heading2.copyWith(
                      color: AppColors.textColorBlack,
                      fontSize: 32,
                      fontWeight: FontWeight.w400
                  ),
                ),
                const SizedBox(height: 8),
                Text(
                  "Setup your profile to continue the experience",
                  style: AppTextStyles.subtitle.copyWith(
                    color: AppColors.textColorBlack,
                  ),
                ),
                const SizedBox(height: 40),

                Text(
                  "Profile photo",
                  style: AppTextStyles.subtitle.copyWith(
                    color: AppColors.textColorBlack,
                  ),
                ),
                Center(
                  child: Obx(() {
                    return Stack(
                      children: [
                        Container(
                          width: 120,
                          height: 120,
                          decoration: BoxDecoration(
                            shape: BoxShape.circle,
                            color: Colors.grey[200],
                            image: DecorationImage(
                              image: controller.selectedImage.value != null ?
                              FileImage(controller.selectedImage.value!) :
                              AssetImage(ConstantImages.userIconImage) as ImageProvider,
                              fit: BoxFit.cover,
                            ),
                          ),
                        ),
                        Positioned(
                          bottom: 4,
                          right: 4,
                          child: GestureDetector(
                            onTap: () {
                              controller.showImageSource();
                              // controller.pickImage();
                            },
                            child: Container(
                              padding: const EdgeInsets.all(6),
                              decoration: const BoxDecoration(
                                color: Colors.white,
                                shape: BoxShape.circle,
                              ),
                              child: const Icon(
                                Icons.camera_alt,
                                color: Colors.orange,
                                size: 20,
                              ),
                            ),
                          ),
                        ),
                      ],
                    );
                  }),
                ),
                // Center(
                //   child: Stack(
                //     children: [
                //       Container(
                //         width: 120,
                //         height: 120,
                //         decoration: BoxDecoration(
                //           shape: BoxShape.circle,
                //           color: Colors.grey[200],
                //           image: DecorationImage(
                //             image: AssetImage(ConstantImages.userIconImage),
                //             fit: BoxFit.cover,
                //           ),
                //         ),
                //       ),
                //       Positioned(
                //         bottom: 4,
                //         right: 4,
                //         child: Container(
                //           padding: const EdgeInsets.all(6),
                //           decoration: const BoxDecoration(
                //             color: Colors.white,
                //             shape: BoxShape.circle,
                //           ),
                //           child: const Icon(
                //             Icons.camera_alt,
                //             color: Colors.orange,
                //             size: 20,
                //           ),
                //         ),
                //       ),
                //     ],
                //   ),
                // ),
                const SizedBox(height: 40),

                // Name Field
                Text("Name", style: AppTextStyles.subtitle.copyWith(
                  color: AppColors.textColorBlack,
                ),),
                const SizedBox(height: 8),
                CustomTextField(
                  controller: nameController,
                  hintText: "Enter your Full Name",
                  prefixIcon: Icons.person_outline,
                ),
                const SizedBox(height: 24),

                // Phone Number
                const Text("Phone Number", style: TextStyle(fontWeight: FontWeight.w600)),
                const SizedBox(height: 8),
                const CustomTextField(
                  hintText: "Enter your Mobile Number",
                  prefixIcon: Icons.phone,
                ),
                const SizedBox(height: 24),

                // Gender
                const Text("Gender", style: TextStyle(fontWeight: FontWeight.w600)),
                const SizedBox(height: 8),
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 16),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(12),
                    border: Border.all(color: AppColors.textColorBlack.withValues(alpha: 0.15)),
                  ),
                  child: DropdownButtonHideUnderline(
                    child: DropdownButton<String>(
                      value: selectedGender,
                      hint: const Text("Select"),
                      isExpanded: true,
                      items: ["Male", "Female", "Other"]
                          .map((e) => DropdownMenuItem(value: e, child: Text(e)))
                          .toList(),
                      onChanged: (value) {
                        setState(() => selectedGender = value);
                      },
                    ),
                  ),
                ),

                const SizedBox(height: 40),

                RoundButton(
                  title: 'Continue',
                  onPressed: (){
                    Get.toNamed(Routes.guestLoginScreen);
                  },
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
