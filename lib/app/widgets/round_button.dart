
import 'package:flutter/material.dart';
import 'package:ozie_solution_ui/app/color/app_colors.dart';
import 'package:ozie_solution_ui/app/theme/app_text_styles.dart';

class RoundButton extends StatelessWidget {
  final String title;
  final VoidCallback? onPressed;
  final double buttonHeight, buttonWidth;
  final Widget? child;
  final bool isLoading;

  const RoundButton({
    super.key,
    required this.title,
    this.child,
    required this.onPressed,
    this.buttonHeight = 50.0,
    this.buttonWidth = 360,
    this.isLoading = false,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: isLoading ? null : onPressed,
      child: Center(
        child: Container(
          height: buttonHeight,
          width: buttonWidth,
          decoration: BoxDecoration(
            color: AppColors.primaryColor,
            borderRadius: BorderRadius.circular(12),
          ),
          child: Center(
            child: isLoading ?
            CircularProgressIndicator(color: Colors.white) : child ??
                Text(title,
                  style: AppTextStyles.subtitle.copyWith(
                    fontSize: 18,
                    color: AppColors.textColorWhite,
                  ),
                ),
          ),
        ),
      ),
    );
  }
}
