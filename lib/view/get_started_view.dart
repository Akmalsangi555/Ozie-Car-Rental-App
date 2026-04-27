import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:ozie_solution_ui/app/color/app_colors.dart';
import 'package:ozie_solution_ui/app/theme/app_text_styles.dart';
import 'package:ozie_solution_ui/app/utils/constant_images.dart';
import 'package:ozie_solution_ui/app/widgets/round_button.dart';

import '../app/routes/app_routes.dart';

class GetStartedView extends StatelessWidget {
  const GetStartedView({super.key});

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;
    final height = size.height;
    // final width = size.width;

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
            padding: const EdgeInsets.symmetric(horizontal: 0.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                SizedBox(height: height * 0.12),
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
                        "Rent Car You\nCan Trust",
                        style: AppTextStyles.heading1.copyWith(
                          color: AppColors.textColorBlack,
                          fontWeight: FontWeight.w400
                        ),
                      ),
                      const SizedBox(height: 16),

                      // Subtitle
                      Text(
                        "Clean, trusted cars near you with a strict non-smoking policy, making every drive fresher and more comfortable",
                        style: AppTextStyles.subtitle.copyWith(
                          color: AppColors.textColorBlack,
                        ),
                      ),

                      const SizedBox(height: 30),
                      RoundButton(
                        title: 'Get Started',
                        onPressed: () {
                          Get.toNamed(Routes.roleSelectionScreen);
                        },
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
