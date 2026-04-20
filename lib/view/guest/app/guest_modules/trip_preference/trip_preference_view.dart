import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:ozie_solution_ui/app/color/app_colors.dart';
import 'package:ozie_solution_ui/app/utils/constant_images.dart';
import 'trip_preference_controller.dart';
import '../../../../../app/widgets/primary_button.dart';

class TripPreferenceView extends GetView<TripPreferenceController> {
  const TripPreferenceView({super.key});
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
        child: Column(
          children: [
            // Custom App Bar
            SafeArea(
              child: Padding(
                padding: const EdgeInsets.symmetric(
                  horizontal: 16,
                  vertical: 10,
                ),
                child: Row(
                  children: [
                    GestureDetector(
                      onTap: () => Get.back(),
                      child: Container(
                        padding: const EdgeInsets.all(8),
                        decoration: BoxDecoration(
                          color: Colors.white,
                          shape: BoxShape.circle,
                          border: Border.all(color: AppColors.divider),
                        ),
                        child: const Icon(
                          Icons.arrow_back_ios_new,
                          size: 16,
                          color: AppColors.black,
                        ),
                      ),
                    ),
                    const Expanded(
                      child: Center(
                        child: Text(
                          'Trip Preference',
                          style: TextStyle(
                            fontSize: 18,
                            fontWeight: FontWeight.w600,
                            color: AppColors.textDark,
                          ),
                        ),
                      ),
                    ),
                    const SizedBox(width: 40), // Balance the back button
                  ],
                ),
              ),
            ),

            Expanded(
              child: SingleChildScrollView(
                padding: const EdgeInsets.fromLTRB(20, 0, 20, 100),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // Car image section
                    Center(
                      child: Column(
                        children: [
                          Image.asset(
                            ConstantImages.carImage,
                            height: 150,
                            width: double.infinity,
                            fit: BoxFit.contain,
                          ),
                          const SizedBox(height: 12),
                          // Pagination indicators
                          Row(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              Container(
                                width: 24,
                                height: 6,
                                decoration: BoxDecoration(
                                  color: AppColors.primaryColor,
                                  borderRadius: BorderRadius.circular(3),
                                ),
                              ),
                              const SizedBox(width: 4),
                              ...List.generate(
                                3,
                                (index) => Container(
                                  margin: const EdgeInsets.symmetric(
                                    horizontal: 2,
                                  ),
                                  width: 6,
                                  height: 6,
                                  decoration: BoxDecoration(
                                    color: Colors.grey.shade300,
                                    shape: BoxShape.circle,
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ],
                      ),
                    ),

                    const SizedBox(height: 30),

                    _label('Pick-Up Location'),
                    const SizedBox(height: 8),
                    _locationField(
                      Icons.location_on_outlined,
                      'New York (JFK) - John F...',
                    ),

                    const SizedBox(height: 16),

                    _label('Drop-Off Location'),
                    const SizedBox(height: 8),
                    _locationField(
                      Icons.location_on_outlined,
                      'New York (JFK) - John F...',
                    ),

                    const SizedBox(height: 16),

                    Row(
                      children: [
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              _label('Pick-Up Date'),
                              const SizedBox(height: 8),
                              _dateTimeField(
                                '12/03/26',
                                Icons.calendar_today_outlined,
                              ),
                            ],
                          ),
                        ),
                        const SizedBox(width: 12),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              _label('Pick-Up Time'),
                              const SizedBox(height: 8),
                              _dateTimeField(
                                '7:12 PM',
                                Icons.access_time_outlined,
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),

                    const SizedBox(height: 16),

                    Row(
                      children: [
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              _label('Drop-Off Date'),
                              const SizedBox(height: 8),
                              _dateTimeField(
                                'Select date',
                                Icons.calendar_today_outlined,
                              ),
                            ],
                          ),
                        ),
                        const SizedBox(width: 12),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              _label('Drop-Off Time'),
                              const SizedBox(height: 8),
                              _dateTimeField(
                                'Select time',
                                Icons.access_time_outlined,
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),

                    const SizedBox(height: 24),

                    // Cancellation Policy Card
                    Container(
                      padding: const EdgeInsets.all(16),
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(16),
                        boxShadow: [
                          BoxShadow(
                            color: Colors.black.withValues(alpha: 0.05),
                            blurRadius: 10,
                            offset: const Offset(0, 4),
                          ),
                        ],
                      ),
                      child: const Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            'Cancellation Policy',
                            style: TextStyle(
                              fontSize: 16,
                              fontWeight: FontWeight.bold,
                              color: AppColors.textDark,
                            ),
                          ),
                          SizedBox(height: 8),
                          Text(
                            'Free cancellation up to 24 hours before trip start.',
                            style: TextStyle(
                              fontSize: 13,
                              color: AppColors.textMedium,
                              height: 1.5,
                            ),
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(height: 24),
                    PrimaryButton(
                      label: 'Continue',
                      trailing: const Text(
                        '  \$45 / day',
                        style: TextStyle(
                          color: Colors.white,
                          fontWeight: FontWeight.w600,
                          fontSize: 16,
                        ),
                      ),
                      onTap: controller.continueBooking,
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _label(String t) => Text(
    t,
    style: const TextStyle(
      fontSize: 14,
      color: Colors.black87,
      fontWeight: FontWeight.w600,
    ),
  );

  Widget _locationField(IconData icon, String hint) => Container(
    padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 14),
    decoration: BoxDecoration(
      color: Colors.white,
      borderRadius: BorderRadius.circular(12),
      border: Border.all(color: Colors.grey.shade200),
    ),
    child: Row(
      children: [
        Icon(icon, size: 20, color: Colors.grey),
        const SizedBox(width: 10),
        Text(hint, style: TextStyle(fontSize: 14, color: Colors.grey.shade600)),
      ],
    ),
  );

  Widget _dateTimeField(String hint, IconData icon) => Container(
    padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 13),
    decoration: BoxDecoration(
      color: Colors.white,
      borderRadius: BorderRadius.circular(12),
      border: Border.all(color: Colors.grey.shade200),
    ),
    child: Row(
      children: [
        Expanded(
          child: Text(
            hint,
            style: TextStyle(fontSize: 13, color: Colors.grey.shade600),
          ),
        ),
        Icon(icon, size: 18, color: AppColors.primaryColor),
      ],
    ),
  );
}
