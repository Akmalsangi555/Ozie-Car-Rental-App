import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:ozie_solution_ui/app/color/app_colors.dart';
import 'package:ozie_solution_ui/app/routes/app_routes.dart';
import 'package:ozie_solution_ui/app/theme/app_text_styles.dart';
import 'package:ozie_solution_ui/app/utils/constant_images.dart';
import 'package:ozie_solution_ui/app/widgets/custom_text_field.dart';
import 'package:ozie_solution_ui/app/widgets/footer_widget.dart';
import 'package:ozie_solution_ui/app/widgets/round_button.dart';
import 'package:ozie_solution_ui/viewmodel/guest_auth_controller/guest_auth_controller.dart';

class GuestSignupView extends StatelessWidget {
  const GuestSignupView({super.key});

  @override
  Widget build(BuildContext context) {
    final GuestAuthController controller = Get.put(GuestAuthController());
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

                        // Title
                        const Text(
                          "Create Your Account",
                          style: TextStyle(fontSize: 28, fontWeight: FontWeight.bold),
                        ),
                        const SizedBox(height: 8),
                        Text(
                          "Sign-up to start your experience",
                          style: TextStyle(fontSize: 16, color: Colors.grey[700]),
                        ),

                        const SizedBox(height: 32),

                        // Name Field
                        const Text("Name", style: TextStyle(fontWeight: FontWeight.w600)),
                        const SizedBox(height: 8),
                        const CustomTextField(
                          hintText: "Enter your Full Name",
                          prefixIcon: Icons.person_outline,
                        ),

                        const SizedBox(height: 20),

                        // Email Field
                        const Text("Email", style: TextStyle(fontWeight: FontWeight.w600)),
                        const SizedBox(height: 8),
                        const CustomTextField(
                          hintText: "Enter your Email",
                          prefixIcon: Icons.email_outlined,
                        ),

                        const SizedBox(height: 20),

                        // Phone Field
                        const Text("Phone Number", style: TextStyle(fontWeight: FontWeight.w600)),
                        const SizedBox(height: 8),
                        const CustomTextField(
                          hintText: "Enter your Mobile Number",
                          prefixIcon: Icons.phone_outlined,
                        ),

                        const SizedBox(height: 16),

                        Row(
                          children: [
                            Obx(() => Checkbox(
                              value: controller.isTermsAccepted.value,
                              onChanged: controller.toggleTerms,
                              activeColor: AppColors.primaryColor,
                              materialTapTargetSize: MaterialTapTargetSize.shrinkWrap,
                              visualDensity: const VisualDensity(
                                horizontal: VisualDensity.minimumDensity,
                                vertical: VisualDensity.minimumDensity,
                              ),
                            )),
                            SizedBox(width: 5),
                            const Expanded(
                              child: Text(
                                "I agree with Terms & Condition",
                                style: TextStyle(fontSize: 14),
                              ),
                            ),
                          ],
                        ),

                        const SizedBox(height: 24),

                        // Signup Button
                        RoundButton(
                          title: "Signup",
                          onPressed: () {
                            Get.toNamed(Routes.verifyOTPScreen, arguments: Routes.guestProfileScreen);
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
                                  ),),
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
                    leadingText: "Already have an account? ",
                    actionText: 'Login',
                    routeName: Routes.guestLoginScreen
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
