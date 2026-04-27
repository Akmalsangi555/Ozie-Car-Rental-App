import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:ozie_solution_ui/app/routes/app_routes.dart';
import 'package:ozie_solution_ui/app/utils/constant_images.dart';
import 'active_trips_controller.dart';

class ActiveTripsView extends GetView<ActiveTripsController> {
  const ActiveTripsView({super.key});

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
              children: [
                const SizedBox(height: 20),

                // Header
                Row(
                  children: [
                    GestureDetector(
                      onTap: () => Get.back(),
                      child: Container(
                        padding: const EdgeInsets.all(8),
                        decoration: BoxDecoration(
                          color: Colors.white,
                          shape: BoxShape.circle,
                          border: Border.all(color: Colors.grey.shade300),
                        ),
                        child: const Icon(
                          Icons.arrow_back_ios_new,
                          size: 18,
                          color: Colors.black87,
                        ),
                      ),
                    ),
                    const Expanded(
                      child: Center(
                        child: Text(
                          'Ongoing Trips',
                          style: TextStyle(
                            fontSize: 20,
                            fontWeight: FontWeight.w600,
                            color: Colors.black87,
                          ),
                        ),
                      ),
                    ),
                    const SizedBox(width: 40),
                  ],
                ),

                const SizedBox(height: 24),

                // Trip Card - Matching Screenshot
                Container(
                  padding: const EdgeInsets.all(20),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(20),
                    boxShadow: [
                      BoxShadow(
                        color: Colors.black.withValues(alpha: 0.06),
                        blurRadius: 15,
                        offset: const Offset(0, 5),
                      ),
                    ],
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      // Guest Info
                      Row(
                        children: [
                          CircleAvatar(
                            radius: 28,
                            backgroundImage: const NetworkImage(
                              'https://images.unsplash.com/photo-1494790108377-be9c29b29330?w=200&h=200&fit=crop',
                            ),
                          ),
                          const SizedBox(width: 16),
                          const Text(
                            'Ayesha K.',
                            style: TextStyle(
                              fontSize: 18,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                        ],
                      ),

                      const SizedBox(height: 24),

                      // Details
                      _detailRow(Icons.directions_car_outlined, 'Vehicle', 'BMW X5'),
                      const SizedBox(height: 16),
                      _detailRow(Icons.location_on_outlined, 'Pickup Location', '123 Main Street, San Francisco'),
                      const SizedBox(height: 16),
                      _detailRow(Icons.calendar_today_outlined, 'Trip Start', 'March 5, 2026 - 10:00 AM'),
                      const SizedBox(height: 16),
                      _detailRow(Icons.calendar_today_outlined, 'Trip End', 'March 8, 2026 - 12:00 AM'),

                      const SizedBox(height: 32),

                      // Action Buttons
                      _actionButton(
                        text: 'Message Guest',
                        color: Colors.white,
                        textColor: Colors.black87,
                        borderColor: Colors.grey.shade300,
                        onTap: () {
                            controller.messageGuest('Ayesha K.');
                        },
                      ),
                      const SizedBox(height: 12),

                      _actionButton(
                        text: 'View Check-In Photos',
                        color: Colors.grey.shade100,
                        textColor: Colors.black87,
                        onTap: () {
                          Get.toNamed(Routes.checkInCheckOutPage);
                        },
                      ),
                      const SizedBox(height: 12),

                      _actionButton(
                        text: 'Report Issue',
                        color: Colors.white,
                        textColor: Colors.red,
                        borderColor: Colors.red,
                        onTap: () {},
                      ),
                    ],
                  ),
                ),

                const SizedBox(height: 40),
              ],
            ),
          ),
        ),
      ),
    );
  }

  // Reusable Detail Row
  Widget _detailRow(IconData icon, String label, String value) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Icon(icon, size: 22, color: Colors.grey.shade600),
        const SizedBox(width: 16),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                label,
                style: const TextStyle(
                  fontSize: 13,
                  color: Colors.grey,
                ),
              ),
              const SizedBox(height: 2),
              Text(
                value,
                style: const TextStyle(
                  fontSize: 15,
                  fontWeight: FontWeight.w500,
                  color: Colors.black87,
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }

  // Reusable Action Button
  Widget _actionButton({
    required String text,
    required Color color,
    required Color textColor,
    Color? borderColor,
    required VoidCallback onTap,
  }) {
    return SizedBox(
      width: double.infinity,
      height: 52,
      child: ElevatedButton(
        onPressed: onTap,
        style: ElevatedButton.styleFrom(
          backgroundColor: color,
          foregroundColor: textColor,
          elevation: 0,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(30),
            side: borderColor != null ?
            BorderSide(color: borderColor, width: 1.5) : BorderSide.none,
          ),
        ),
        child: Text(
          text,
          style: const TextStyle(
            fontSize: 16,
            fontWeight: FontWeight.w600,
          ),
        ),
      ),
    );
  }
}
