import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:ozie_solution_ui/app/color/app_colors.dart';
import 'package:ozie_solution_ui/app/theme/app_text_styles.dart';
import 'package:ozie_solution_ui/app/utils/constant_images.dart';
import 'ratings_reviews_controller.dart';

class RatingsReviewsView extends GetView<RatingsReviewsController> {
  const RatingsReviewsView({super.key});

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
          child: Column(
            children: [
              // Header
              Padding(
                padding: const EdgeInsets.fromLTRB(16, 16, 16, 12),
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
                        child: const Icon(Icons.arrow_back_ios_new, size: 16, color: AppColors.black),
                      ),
                    ),
                    const Expanded(
                      child: Center(
                        child: Text(
                          'Guest Reviews',
                          style: AppTextStyles.heading3,
                        ),
                      ),
                    ),
                    const SizedBox(width: 40),
                  ],
                ),
              ),
              Expanded(
                child: SingleChildScrollView(
                  padding: const EdgeInsets.fromLTRB(20, 16, 20, 40),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      // Rating Summary Card
                      Container(
                        padding: const EdgeInsets.all(20),
                        decoration: BoxDecoration(
                          color: Colors.white,
                          borderRadius: BorderRadius.circular(16),
                          border: Border.all(color: AppColors.divider),
                        ),
                        child: Row(
                          children: [
                            Column(
                              children: [
                                Text(
                                  controller.overallRating.value.toString(),
                                  style: const TextStyle(fontSize: 40, fontWeight: FontWeight.w700, color: AppColors.primary),
                                ),
                                const Row(
                                  children: [
                                    Icon(Icons.star, color: Colors.amber, size: 16),
                                    Icon(Icons.star, color: Colors.amber, size: 16),
                                    Icon(Icons.star, color: Colors.amber, size: 16),
                                    Icon(Icons.star, color: Colors.amber, size: 16),
                                    Icon(Icons.star_half, color: Colors.amber, size: 16),
                                  ],
                                ),
                              ],
                            ),
                            const SizedBox(width: 24),
                            Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  const Text('Rating Summary Card', style: TextStyle(fontSize: 14, fontWeight: FontWeight.w600, color: AppColors.textDark)),
                                  Text('Based on ${controller.totalReviews.value} guest reviews', style: TextStyle(fontSize: 12, color: AppColors.textLight)),
                                ],
                              ),
                            ),
                          ],
                        ),
                      ),
                      const SizedBox(height: 24),
                      const Text('Rating Breakdown', style: TextStyle(fontSize: 14, fontWeight: FontWeight.w600, color: AppColors.textDark)),
                      const SizedBox(height: 12),
                      Container(
                        padding: const EdgeInsets.all(16),
                        decoration: BoxDecoration(
                          color: Colors.white,
                          borderRadius: BorderRadius.circular(16),
                          border: Border.all(color: AppColors.divider),
                        ),
                        child: Column(
                          children: controller.breakdown.entries.map((e) => _breakdownRow(e.key, e.value)).toList(),
                        ),
                      ),
                      const SizedBox(height: 24),
                      const Text('Guest Reviews', style: TextStyle(fontSize: 14, fontWeight: FontWeight.w600, color: AppColors.textDark)),
                      const SizedBox(height: 12),
                      _reviewCard('John Doe', 5.0, '24 Oct, 2025', 'The vehicle was in excellent condition and the host was very responsive. Highly recommend!'),
                      _reviewCard('Sarah Smith', 4.5, '20 Oct, 2025', 'Great car, smooth pickup process. Will book again.'),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _breakdownRow(String label, double rating) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(label, style: const TextStyle(fontSize: 13, color: AppColors.textMedium)),
          Row(
            children: [
              ...List.generate(5, (index) => Icon(Icons.star, color: index < rating.floor() ? Colors.amber : Colors.grey[300], size: 14)),
              const SizedBox(width: 8),
              Text(rating.toString(), style: const TextStyle(fontSize: 13, fontWeight: FontWeight.w600, color: AppColors.textDark)),
            ],
          ),
        ],
      ),
    );
  }

  Widget _reviewCard(String name, double rating, String date, String review) {
    return Container(
      margin: const EdgeInsets.only(bottom: 16),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: AppColors.divider),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Row(
                children: [
                  const CircleAvatar(radius: 16, backgroundImage: AssetImage(ConstantImages.userIconImage)),
                  const SizedBox(width: 10),
                  Text(name, style: const TextStyle(fontSize: 14, fontWeight: FontWeight.w600)),
                ],
              ),
              Text(date, style: TextStyle(fontSize: 11, color: AppColors.textLight)),
            ],
          ),
          const SizedBox(height: 10),
          Row(
            children: List.generate(5, (index) => Icon(Icons.star, color: index < rating.floor() ? Colors.amber : Colors.grey[300], size: 14)),
          ),
          const SizedBox(height: 8),
          Text(review, style: TextStyle(fontSize: 13, color: AppColors.textMedium, height: 1.4)),
        ],
      ),
    );
  }
}
