import 'package:get/get.dart';
import 'package:ozie_solution_ui/app/routes/app_routes.dart';
import 'package:pinput/pinput.dart';
import 'package:flutter/material.dart';
import 'package:ozie_solution_ui/app/color/app_colors.dart';
import 'package:ozie_solution_ui/app/widgets/round_button.dart';
import 'package:ozie_solution_ui/app/theme/app_text_styles.dart';
import 'package:ozie_solution_ui/app/utils/constant_images.dart';
import 'package:ozie_solution_ui/app/widgets/footer_widget.dart';

class OtpVerificationScreen extends StatefulWidget {
  const OtpVerificationScreen({super.key});

  @override
  State<OtpVerificationScreen> createState() => _OtpVerificationScreenState();
}

class _OtpVerificationScreenState extends State<OtpVerificationScreen> {
  String pinValue = '';
  final TextEditingController otpController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    // Get the destination route from arguments, default to guestProfileScreen
    final String nextRoute = Get.arguments ?? Routes.guestProfileScreen;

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
            padding: const EdgeInsets.symmetric(horizontal: 24.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const SizedBox(height: 40),
                Text(
                  "Verify Your Account",
                  style: AppTextStyles.heading1.copyWith(
                    color: AppColors.textColorBlack,
                    fontWeight: FontWeight.w400,
                  ),
                ),
                const SizedBox(height: 8),
                Text(
                  "Enter the 6-digit code sent to your phone or email",
                  style: AppTextStyles.subtitle.copyWith(
                    color: AppColors.textColorBlack,
                  ),
                ),
                const SizedBox(height: 40),

                Pinput(
                  length: 6,
                  controller: otpController,
                  defaultPinTheme: PinTheme(
                    width: 51,
                    height: 51,
                    textStyle: const TextStyle(
                      color: AppColors.primaryTextColor,
                    ),
                    padding: const EdgeInsets.symmetric(horizontal: 20),
                    margin: const EdgeInsets.symmetric(horizontal: 2),
                    decoration: BoxDecoration(
                      color: AppColors.textColorWhite,
                      borderRadius: BorderRadius.circular(12),
                      border: Border.all(
                        color: const Color(0xff141414).withValues(alpha: 0.15),
                        width: 1.5,
                      ),
                    ),
                  ),
                  focusedPinTheme: PinTheme(
                    width: 51,
                    height: 51,
                    textStyle: const TextStyle(
                      color: AppColors.primaryTextColor,
                      fontSize: 20,
                    ),
                    decoration: BoxDecoration(
                      color: AppColors.textColorWhite,
                      borderRadius: BorderRadius.circular(12),
                      border: Border.all(color: AppColors.primaryColor),
                    ),
                  ),
                  submittedPinTheme: PinTheme(
                    width: 51,
                    height: 51,
                    textStyle: const TextStyle(
                      color: AppColors.primaryTextColor,
                      fontSize: 20,
                    ),
                    decoration: BoxDecoration(
                      color: AppColors.primaryColor,
                      borderRadius: BorderRadius.circular(12),
                      border: Border.all(color: AppColors.primaryColor),
                    ),
                  ),
                  showCursor: true,
                  onChanged: (value) {
                    setState(() {
                      pinValue = value;
                    });
                  },
                ),

                const SizedBox(height: 16),
                Text(
                  "You'll receive the code in 30 seconds",
                  style: AppTextStyles.subtitle.copyWith(
                    fontSize: 14,
                    color: AppColors.textColorBlack.withValues(alpha: 0.6),
                  ),
                ),

                const SizedBox(height: 50),
                RoundButton(
                  title: 'Verify',
                  onPressed: () {
                    Get.toNamed(nextRoute);
                  },
                ),

                const SizedBox(height: 30),

                FooterWidget(
                  leadingText: "Don't have an account? ",
                  actionText: 'Resend otp',
                  routeName: '',
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
