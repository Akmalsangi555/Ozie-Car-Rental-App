import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:ozie_solution_ui/app/color/app_colors.dart';

class CustomAppBar extends StatelessWidget implements PreferredSizeWidget {
  final String title;
  final bool showBack;
  final Widget? action;

  const CustomAppBar({super.key, required this.title, this.showBack = true, this.action});

  @override
  Size get preferredSize => const Size.fromHeight(56);

  @override
  Widget build(BuildContext context) {
    return AppBar(
      backgroundColor: Colors.white,
      elevation: 0,
      centerTitle: true,
      leading: showBack
          ? GestureDetector(
              onTap: () => Get.back(),
              child: Container(
                margin: const EdgeInsets.all(8),
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  border: Border.all(color: AppColors.divider),
                ),
                child: const Icon(Icons.arrow_back_ios_new, size: 16, color: AppColors.black),
              ),
            )
          : null,
      title: Text(title,
        style: const TextStyle(fontSize: 17, fontWeight: FontWeight.w600, color: AppColors.textDark)),
      actions: action != null ? [action!, const SizedBox(width: 16)] : null,
    );
  }
}
