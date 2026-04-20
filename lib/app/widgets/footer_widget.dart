
import 'package:flutter/material.dart';
import 'package:ozie_solution_ui/app/color/app_colors.dart';
import 'package:ozie_solution_ui/app/theme/app_text_styles.dart';

class FooterWidget extends StatelessWidget {
  final String leadingText;
  final String actionText;
  final String routeName;

  const FooterWidget({super.key,
    required this.leadingText,
    required this.actionText,
    required this.routeName,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.only(bottom: 20),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Text(leadingText,
              style: AppTextStyles.subtitle.copyWith(
                fontSize: 14,
                color: AppColors.textColorBlack.withValues(alpha: 0.6),
              ),
          ),
          GestureDetector(
            onTap: () {
              Navigator.pushNamed(context, routeName);
            },
            child: Text(actionText,
              style: AppTextStyles.subtitle.copyWith(
                fontSize: 14,
                fontWeight: FontWeight.w600,
                color: AppColors.primaryColor,
                decoration: TextDecoration.underline,
                decorationColor: AppColors.primaryColor,
              ),
            ),
          )
        ],
      ),
    );
  }
}
