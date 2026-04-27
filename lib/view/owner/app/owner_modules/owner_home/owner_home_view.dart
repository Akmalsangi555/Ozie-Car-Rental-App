import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:ozie_solution_ui/app/color/app_colors.dart';
import 'package:ozie_solution_ui/app/theme/app_text_styles.dart';
import 'package:ozie_solution_ui/app/utils/constant_images.dart';
import 'owner_home_controller.dart';
import 'widget/ongoing_trip_card.dart';
import 'widget/pending_request_card.dart';
import 'widget/quick_action_card.dart';
import 'widget/stat_card.dart';

class OwnerHomeView extends GetView<OwnerHomeController> {
  const OwnerHomeView({super.key});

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
            padding: const EdgeInsets.symmetric(horizontal: 20),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const SizedBox(height: 20),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'Welcome Back!',
                          style: AppTextStyles.bodyMedium.copyWith(color: AppColors.textMedium),
                        ),
                        Text(
                          'Manage Your Cars\nand Earnings',
                          style: AppTextStyles.heading3.copyWith(height: 1.2),
                        ),
                      ],
                    ),
                    Container(
                      width: 38,
                      height: 38,
                      decoration: BoxDecoration(
                        color: Colors.white.withValues(alpha: 0.8),
                        shape: BoxShape.circle,
                      ),
                      child: const Icon(
                        Icons.notifications_outlined,
                        size: 20,
                        color: AppColors.textDark,
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 24),

                SizedBox(
                  height: 120,
                  child: ListView(
                    scrollDirection: Axis.horizontal,
                    children: [
                      StatCard(
                        label: 'Active Cars',
                        value: controller.activeCars.value.toString(),
                        icon: Icons.directions_car_outlined,
                      ),
                      StatCard(
                        label: 'Earnings',
                        value: '\$${controller.totalEarnings.value}',
                        icon: Icons.account_balance_wallet_outlined,
                      ),
                      StatCard(
                        label: 'Incoming Bookings',
                        value: controller.incomingBookings.value.toString(),
                        icon: Icons.calendar_today_outlined,
                      ),
                      StatCard(
                        label: 'Ratings',
                        value: controller.rating.value.toString(),
                        icon: Icons.star_outline,
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 24),
                const Text(
                  'Quick Actions',
                  style: TextStyle(fontSize: 16, fontWeight: FontWeight.w600, color: AppColors.textDark),
                ),
                const SizedBox(height: 12),

                SizedBox(
                  height: 120,
                  child: ListView(
                    scrollDirection: Axis.horizontal,
                    children: [
                      QuickActionCard(
                        label: 'Add New Car',
                        icon: Icons.add_circle_outline,
                        onTap: controller.addNewCar,
                      ),
                      QuickActionCard(
                        label: 'Reviews',
                        icon: Icons.add_circle_outline,
                        onTap: controller.goToReviews,
                      ),
                      QuickActionCard(
                        label: 'View Booking',
                        icon: Icons.add_circle_outline,
                        onTap: controller.goToMessages,
                      ),
                      QuickActionCard(
                        label: 'Messages',
                        icon: Icons.chat_bubble_outline,
                        onTap: controller.goToMessages,
                      ),
                      QuickActionCard(
                        label: 'Earnings',
                        icon: Icons.chat_bubble_outline,
                        onTap: controller.goToEarnings,
                      ),
                    ],
                  ),
                ),

                const SizedBox(height: 24),

                Text(
                  'Pending Requests',
                  style: TextStyle(fontSize: 16, fontWeight: FontWeight.w600, color: AppColors.textDark),
                ),
                const SizedBox(height: 10),
                const PendingRequestCard(),
                const SizedBox(height: 24),
                Text(
                  'Ongoing Trips',
                  style: TextStyle(fontSize: 16, fontWeight: FontWeight.w600, color: AppColors.textDark),
                ),
                const SizedBox(height: 10),
                const OngoingTripCard(),
                const SizedBox(height: 50),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
