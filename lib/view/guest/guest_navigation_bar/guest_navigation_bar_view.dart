import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:ozie_solution_ui/app/color/app_colors.dart';
import 'package:ozie_solution_ui/app/utils/constant_images.dart';
import 'package:ozie_solution_ui/view/guest/app/guest_modules/chat/chat_view.dart';
import 'package:ozie_solution_ui/view/guest/app/guest_modules/home/home_view.dart';
import 'package:ozie_solution_ui/view/guest/app/guest_modules/profile/profile_view.dart';
import 'package:ozie_solution_ui/view/guest/app/guest_modules/trip_management/trip_management_view.dart';
import 'guest_navigation_controller.dart';

class GuestNavigationBarView extends GetView<GuestNavigationController> {
  const GuestNavigationBarView({super.key});

  @override
  Widget build(BuildContext context) {
    final pages = [
      const HomeView(),
      Container(

      ),
      const TripManagementView(),
      const ChatView(),
      const ProfileView(),
    ];

    return Obx(
      () => Scaffold(
        extendBody: true,
        backgroundColor: Colors.transparent,
        body: pages[controller.currentIndex.value],
        bottomNavigationBar: Container(
          decoration: const BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.only(
              topLeft: Radius.circular(30),
              topRight: Radius.circular(30),
            ),
            boxShadow: [
              BoxShadow(
                color: Color(0x1A000000),
                blurRadius: 10,
                offset: Offset(0, -2),
              ),
            ],
          ),
          child: SafeArea(
            top: false,
            child: Padding(
              padding: const EdgeInsets.symmetric(vertical: 8),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceAround,
                children: [
                  _NavItem(
                    icon: ConstantImages.homeIconImage,
                    label: 'Home',
                    index: 0,
                    current: controller.currentIndex.value,
                    onTap: controller.changeTab,
                  ),
                  _NavItem(
                    icon: ConstantImages.directionIconImage,
                    label: 'Direction',
                    index: 1,
                    current: controller.currentIndex.value,
                    onTap: controller.changeTab,
                  ),

                  _NavItem(
                    icon: ConstantImages.tripIconImage,
                    label: 'Trips',
                    index: 2,
                    current: controller.currentIndex.value,
                    onTap: controller.changeTab,
                  ),
                  _NavItem(
                    icon: ConstantImages.chatIconImage,
                    label: 'Chat',
                    index: 3,
                    current: controller.currentIndex.value,
                    onTap: controller.changeTab,
                  ),
                  _NavItem(
                    icon: ConstantImages.profileIconImage,
                    label: 'Profile',
                    index: 4,
                    current: controller.currentIndex.value,
                    onTap: controller.changeTab,
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}

class _NavItem extends StatelessWidget {
  final String icon;
  final String label;
  final int index;
  final int current;
  final Function(int) onTap;
  const _NavItem({
    required this.icon,
    required this.label,
    required this.index,
    required this.current,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final isActive = index == current;
    return GestureDetector(
      onTap: () => onTap(index),
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
        decoration: BoxDecoration(
          color: isActive ? AppColors.primary : Colors.transparent,
          borderRadius: BorderRadius.circular(20),
        ),
        child: Row(
          children: [
            Image.asset(icon, height: 22, width: 22, color: isActive ? Colors.white : AppColors.textLight,),
            if (isActive) ...[
              const SizedBox(width: 6),
              Text(
                label,
                style: const TextStyle(
                  color: Colors.white,
                  fontSize: 13,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ],
          ],
        ),
      ),
    );
  }
}
