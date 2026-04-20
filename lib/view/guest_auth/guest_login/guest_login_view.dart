
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:ozie_solution_ui/app/color/app_colors.dart';
import 'package:ozie_solution_ui/app/routes/app_routes.dart';
import 'package:ozie_solution_ui/app/utils/constant_images.dart';
import 'package:ozie_solution_ui/app/widgets/custom_text_field.dart';
import 'package:ozie_solution_ui/app/widgets/footer_widget.dart';
import 'package:ozie_solution_ui/app/widgets/round_button.dart';

class GuestLoginView extends StatelessWidget {
  const GuestLoginView({super.key});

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
                          "Welcome Back",
                          style: TextStyle(fontSize: 28, fontWeight: FontWeight.bold),
                        ),
                        const SizedBox(height: 8),
                        Text(
                          "Login to your account",
                          style: TextStyle(fontSize: 16, color: Colors.grey[700]),
                        ),

                        const SizedBox(height: 40),

                        // Email Field
                        const Text("Email", style: TextStyle(fontWeight: FontWeight.w600)),
                        const SizedBox(height: 8),
                        const CustomTextField(
                          hintText: "Enter your Email",
                          prefixIcon: Icons.email_outlined,
                        ),

                        const SizedBox(height: 20),

                        // Phone Number Field
                        const Text("Phone Number", style: TextStyle(fontWeight: FontWeight.w600)),
                        const SizedBox(height: 8),
                        const CustomTextField(
                          hintText: "Enter your Mobile Number",
                          prefixIcon: Icons.phone_outlined,
                        ),

                        const SizedBox(height: 32),

                        // Login Button
                        RoundButton(
                          title: "Login",
                          onPressed: () {
                            Get.toNamed(Routes.guestNavigationBar, arguments: Routes.guestProfileScreen);
                          },
                        ),

                        const SizedBox(height: 24),

                        // Or continue with
                        const Row(
                          children: [
                            Expanded(child: Divider()),
                            Padding(
                              padding: EdgeInsets.symmetric(horizontal: 12),
                              child: Text("Or continue with", style: TextStyle(color: Colors.grey)),
                            ),
                            Expanded(child: Divider()),
                          ],
                        ),

                        const SizedBox(height: 20),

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
                  leadingText: "Don't have an account? ",
                  actionText: 'Signup',
                  routeName: Routes.guestSignupScreen
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
