
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:ozie_solution_ui/app/color/app_colors.dart';
import 'package:ozie_solution_ui/app/routes/app_routes.dart';
import 'package:ozie_solution_ui/app/theme/app_text_styles.dart';
import 'package:ozie_solution_ui/app/utils/constant_images.dart';
import 'package:ozie_solution_ui/app/widgets/custom_text_field.dart';
import 'package:ozie_solution_ui/app/widgets/footer_widget.dart';
import 'package:ozie_solution_ui/app/widgets/round_button.dart';
import 'package:ozie_solution_ui/viewmodel/owner_auth/owner_auth_controller.dart';

class OwnerLoginView extends StatelessWidget {
  const OwnerLoginView({super.key});

  @override
  Widget build(BuildContext context) {
    final OwnerAuthController controller = Get.put(OwnerAuthController());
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
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 24),
            child: Column(
              children: [
                Expanded(
                  child: SingleChildScrollView(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const SizedBox(height: 40),

                        Text(
                          "Welcome Back",
                          style: AppTextStyles.heading2.copyWith(
                              color: AppColors.textColorBlack,
                              fontWeight: FontWeight.w400
                          ),
                        ),
                        const SizedBox(height: 0),
                        Text(
                          "Log in to manage cars, bookings, and earnings easily.",
                          style: AppTextStyles.subtitle.copyWith(
                            color: AppColors.textColorBlack,
                            fontWeight: FontWeight.w400
                          ),
                        ),

                        const SizedBox(height: 30),

                        // Email Field
                        const Text("Email", style: TextStyle(fontWeight: FontWeight.w600)),
                        const SizedBox(height: 8),
                        const CustomTextField(
                          hintText: "Enter your Email",
                          prefixIcon: Icons.email_outlined,
                        ),

                        const SizedBox(height: 16),

                        // Phone Field
                        const Text("Phone Number", style: TextStyle(fontWeight: FontWeight.w600)),
                        const SizedBox(height: 8),
                        const CustomTextField(
                          hintText: "Enter your Mobile Number",
                          prefixIcon: Icons.phone_outlined,
                        ),

                        const SizedBox(height: 16),
                        const Text("Password", style: TextStyle(fontWeight: FontWeight.w600)),
                        const SizedBox(height: 8),
                        Obx(() => CustomTextField(
                          hintText: "Enter your Password",
                          prefixIcon: Icons.lock,
                          obscureText: !controller.isPasswordVisible.value,
                          suffixIcon: controller.isPasswordVisible.value ?
                          Icons.visibility : Icons.visibility_off,
                          onSuffixTap: controller.togglePasswordVisibility,
                        )),


                        const SizedBox(height: 40),

                        // Signup Button
                        RoundButton(
                          title: "Login",
                          onPressed: () {
                            Get.toNamed(Routes.ownerNavigationBar);
                          },
                        ),

                        const SizedBox(height: 24),

                        // Or continue with
                        Row(
                          children: [
                            Expanded(child: Divider()),
                            Padding(
                              padding: EdgeInsets.symmetric(horizontal: 12),
                              child: Text("Or continue with",
                                  style: AppTextStyles.bodyMedium.copyWith(
                                      color: AppColors.textColorBlack.withValues(alpha: 0.6),
                                      fontWeight: FontWeight.w400
                                  ),
                              ),
                            ),
                            Expanded(child: Divider()),
                          ],
                        ),

                        const SizedBox(height: 20),

                        // Google & Apple Buttons
                        Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Container(
                              decoration: BoxDecoration(
                                  borderRadius: BorderRadius.circular(10),
                                  border: Border.all(color: AppColors.textColorBlack.withValues(alpha: 0.15))
                              ),
                              child: IconButton(
                                onPressed: () {},
                                icon: Image.asset(ConstantImages.googleImage, height: 32),
                              ),
                            ),
                            const SizedBox(width: 20),
                            Container(
                              decoration: BoxDecoration(
                                borderRadius: BorderRadius.circular(10),
                                border: Border.all(color: AppColors.textColorBlack.withValues(alpha: 0.15))
                              ),
                              child: IconButton(
                                onPressed: () {},
                                icon: Image.asset(ConstantImages.appleImage, height: 32),
                              ),
                            ),
                          ],
                        ),
                        const SizedBox(height: 40),
                      ],
                    ),
                  ),
                ),
                FooterWidget(
                    leadingText: "Don’t have an account? ",
                    actionText: 'Signup',
                    routeName: Routes.ownerSignupScreen
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
