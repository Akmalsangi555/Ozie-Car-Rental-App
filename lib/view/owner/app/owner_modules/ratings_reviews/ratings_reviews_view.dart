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
              // ── Header ─────────────────────────────────────────────
              Padding(
                padding: const EdgeInsets.fromLTRB(16, 16, 16, 12),
                child: Row(
                  children: [
                    GestureDetector(
                      onTap: () => Get.back(),
                      child: Container(
                        padding: const EdgeInsets.all(10),
                        decoration: BoxDecoration(
                          color: Colors.white,
                          shape: BoxShape.circle,
                          border: Border.all(color: AppColors.divider),
                          boxShadow: [
                            BoxShadow(
                              color: Colors.black.withValues(alpha: 0.05),
                              blurRadius: 8,
                              offset: const Offset(0, 2),
                            ),
                          ],
                        ),
                        child: const Icon(
                          Icons.arrow_back_ios_new,
                          size: 18,
                          color: AppColors.black,
                        ),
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
                    const SizedBox(width: 48),
                  ],
                ),
              ),

              // ── Body ───────────────────────────────────────────────
              Expanded(
                child: SingleChildScrollView(
                  padding: const EdgeInsets.fromLTRB(20, 8, 20, 40),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      // ── Rating Summary Card ───────────────────────
                      _sectionLabel('Rating Summary Card'),
                      const SizedBox(height: 10),
                      Obx(() => _buildSummaryCard()),

                      const SizedBox(height: 24),

                      // ── Rating Breakdown ──────────────────────────
                      _sectionLabel('Rating Breakdown'),
                      const SizedBox(height: 10),
                      _buildBreakdownCard(),

                      const SizedBox(height: 24),

                      // ── Guest Review Cards ────────────────────────
                      _sectionLabel('Guest Review Card'),
                      const SizedBox(height: 10),
                      ...controller.reviews
                          .map((r) => _buildReviewCard(r)),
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

  // ── Section Label ───────────────────────────────────────────────────────────

  Widget _sectionLabel(String title) {
    return Text(
      title,
      style: const TextStyle(
        fontSize: 15,
        fontWeight: FontWeight.w600,
        color: AppColors.textDark,
      ),
    );
  }

  // ── Rating Summary Card ─────────────────────────────────────────────────────

  Widget _buildSummaryCard() {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(20),
      decoration: _cardDecoration(),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            '${controller.overallRating.value} / 5.0 Overall Rating',
            style: const TextStyle(
              fontSize: 16,
              fontWeight: FontWeight.w600,
              color: AppColors.textDark,
            ),
          ),
          const SizedBox(height: 8),
          _buildStars(controller.overallRating.value, size: 26),
          const Padding(
            padding: EdgeInsets.symmetric(vertical: 5),
            child: Divider(color: AppColors.divider, thickness: 1),
          ),
          Text(
            'Based on ${controller.totalReviews.value} guest review',
            style: const TextStyle(
              fontSize: 13,
              color: AppColors.textLight,
            ),
          ),
        ],
      ),
    );
  }

  // ── Rating Breakdown Card ───────────────────────────────────────────────────

  Widget _buildBreakdownCard() {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 8),
      decoration: _cardDecoration(),
      child: Column(
        children: controller.breakdown.entries.map((entry) {
          return Padding(
            padding: const EdgeInsets.symmetric(vertical: 10),
            child: Row(
              children: [
                Expanded(
                  child: Text(
                    entry.key,
                    style: const TextStyle(
                      fontSize: 13,
                      color: AppColors.textDark,
                    ),
                  ),
                ),
                _buildStars(entry.value, size: 16),
                const SizedBox(width: 8),
                SizedBox(
                  width: 30,
                  child: Text(
                    entry.value.toStringAsFixed(1),
                    textAlign: TextAlign.right,
                    style: const TextStyle(
                      fontSize: 13,
                      fontWeight: FontWeight.w600,
                      color: AppColors.textDark,
                    ),
                  ),
                ),
              ],
            ),
          );
        }).toList(),
      ),
    );
  }

  // ── Guest Review Card ───────────────────────────────────────────────────────

  Widget _buildReviewCard(ReviewModel review) {
    return Container(
      margin: const EdgeInsets.only(bottom: 14),
      padding: const EdgeInsets.all(16),
      decoration: _cardDecoration(),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Stars + action icons
          Row(
            children: [
              _buildStars(review.rating, size: 18),
              const Spacer(),
              GestureDetector(
                onTap: () => controller.onReply(review),
                child: const Icon(
                  Icons.reply,
                  size: 20,
                  color: AppColors.textLight,
                ),
              ),
              const SizedBox(width: 12),
              GestureDetector(
                onTap: () => controller.onReport(review),
                child: const Icon(
                  Icons.info_outline,
                  size: 20,
                  color: AppColors.primary,
                ),
              ),
            ],
          ),
          const SizedBox(height: 10),

          // Review text
          Text(
            review.comment,
            style: const TextStyle(
              fontSize: 13,
              color: AppColors.textDark,
              height: 1.5,
            ),
          ),
          const SizedBox(height: 12),

          // Reviewer name + date
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                review.reviewerName,
                style: const TextStyle(
                  fontSize: 13,
                  fontWeight: FontWeight.w600,
                  color: AppColors.textDark,
                ),
              ),
              Text(
                review.date,
                style: const TextStyle(
                  fontSize: 12,
                  color: AppColors.textLight,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  // ── Helpers ─────────────────────────────────────────────────────────────────

  Widget _buildStars(double rating, {double size = 20}) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: List.generate(5, (i) {
        if (i < rating.floor()) {
          return Icon(Icons.star_rounded, size: size, color: AppColors.primary);
        } else if (rating - i >= 0.5) {
          return Icon(Icons.star_half_rounded, size: size, color: AppColors.primary);
        } else {
          return Icon(Icons.star_rounded, size: size, color: AppColors.divider);
        }
      }),
    );
  }

  BoxDecoration _cardDecoration() {
    return BoxDecoration(
      color: Colors.white,
      borderRadius: BorderRadius.circular(20),
      border: Border.all(color: AppColors.divider),
      boxShadow: [
        BoxShadow(
          color: Colors.black.withValues(alpha: 0.04),
          blurRadius: 10,
          offset: const Offset(0, 4),
        ),
      ],
    );
  }
}

// class RatingsReviewsView extends GetView<RatingsReviewsController> {
//   const RatingsReviewsView({super.key});
//
//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       body: Container(
//         width: double.infinity,
//         height: double.infinity,
//         decoration: BoxDecoration(
//           image: DecorationImage(
//             image: AssetImage(ConstantImages.bgImage),
//             fit: BoxFit.cover,
//           ),
//         ),
//         child: SafeArea(
//           child: Column(
//             children: [
//               // Header
//               Padding(
//                 padding: const EdgeInsets.fromLTRB(16, 16, 16, 12),
//                 child: Row(
//                   children: [
//                     GestureDetector(
//                       onTap: () => Get.back(),
//                       child: Container(
//                         padding: const EdgeInsets.all(8),
//                         decoration: BoxDecoration(
//                           color: Colors.white,
//                           shape: BoxShape.circle,
//                           border: Border.all(color: AppColors.divider),
//                         ),
//                         child: const Icon(Icons.arrow_back_ios_new, size: 16, color: AppColors.black),
//                       ),
//                     ),
//                     const Expanded(
//                       child: Center(
//                         child: Text(
//                           'Guest Reviews',
//                           style: AppTextStyles.heading3,
//                         ),
//                       ),
//                     ),
//                     const SizedBox(width: 40),
//                   ],
//                 ),
//               ),
//               Expanded(
//                 child: SingleChildScrollView(
//                   padding: const EdgeInsets.fromLTRB(20, 16, 20, 40),
//                   child: Column(
//                     crossAxisAlignment: CrossAxisAlignment.start,
//                     children: [
//                       // Rating Summary Card
//                       Container(
//                         padding: const EdgeInsets.all(20),
//                         decoration: BoxDecoration(
//                           color: Colors.white,
//                           borderRadius: BorderRadius.circular(16),
//                           border: Border.all(color: AppColors.divider),
//                         ),
//                         child: Row(
//                           children: [
//                             Column(
//                               children: [
//                                 Text(
//                                   controller.overallRating.value.toString(),
//                                   style: const TextStyle(fontSize: 40, fontWeight: FontWeight.w700, color: AppColors.primary),
//                                 ),
//                                 const Row(
//                                   children: [
//                                     Icon(Icons.star, color: Colors.amber, size: 16),
//                                     Icon(Icons.star, color: Colors.amber, size: 16),
//                                     Icon(Icons.star, color: Colors.amber, size: 16),
//                                     Icon(Icons.star, color: Colors.amber, size: 16),
//                                     Icon(Icons.star_half, color: Colors.amber, size: 16),
//                                   ],
//                                 ),
//                               ],
//                             ),
//                             const SizedBox(width: 24),
//                             Expanded(
//                               child: Column(
//                                 crossAxisAlignment: CrossAxisAlignment.start,
//                                 children: [
//                                   const Text('Rating Summary Card', style: TextStyle(fontSize: 14, fontWeight: FontWeight.w600, color: AppColors.textDark)),
//                                   Text('Based on ${controller.totalReviews.value} guest reviews', style: TextStyle(fontSize: 12, color: AppColors.textLight)),
//                                 ],
//                               ),
//                             ),
//                           ],
//                         ),
//                       ),
//                       const SizedBox(height: 24),
//                       const Text('Rating Breakdown', style: TextStyle(fontSize: 14, fontWeight: FontWeight.w600, color: AppColors.textDark)),
//                       const SizedBox(height: 12),
//                       Container(
//                         padding: const EdgeInsets.all(16),
//                         decoration: BoxDecoration(
//                           color: Colors.white,
//                           borderRadius: BorderRadius.circular(16),
//                           border: Border.all(color: AppColors.divider),
//                         ),
//                         child: Column(
//                           children: controller.breakdown.entries.map((e) => _breakdownRow(e.key, e.value)).toList(),
//                         ),
//                       ),
//                       const SizedBox(height: 24),
//                       const Text('Guest Reviews', style: TextStyle(fontSize: 14, fontWeight: FontWeight.w600, color: AppColors.textDark)),
//                       const SizedBox(height: 12),
//                       _reviewCard('John Doe', 5.0, '24 Oct, 2025', 'The vehicle was in excellent condition and the host was very responsive. Highly recommend!'),
//                       _reviewCard('Sarah Smith', 4.5, '20 Oct, 2025', 'Great car, smooth pickup process. Will book again.'),
//                     ],
//                   ),
//                 ),
//               ),
//             ],
//           ),
//         ),
//       ),
//     );
//   }
//
//   Widget _breakdownRow(String label, double rating) {
//     return Padding(
//       padding: const EdgeInsets.only(bottom: 12),
//       child: Row(
//         mainAxisAlignment: MainAxisAlignment.spaceBetween,
//         children: [
//           Text(label, style: const TextStyle(fontSize: 13, color: AppColors.textMedium)),
//           Row(
//             children: [
//               ...List.generate(5, (index) => Icon(Icons.star, color: index < rating.floor() ? Colors.amber : Colors.grey[300], size: 14)),
//               const SizedBox(width: 8),
//               Text(rating.toString(), style: const TextStyle(fontSize: 13, fontWeight: FontWeight.w600, color: AppColors.textDark)),
//             ],
//           ),
//         ],
//       ),
//     );
//   }
//
//   Widget _reviewCard(String name, double rating, String date, String review) {
//     return Container(
//       margin: const EdgeInsets.only(bottom: 16),
//       padding: const EdgeInsets.all(16),
//       decoration: BoxDecoration(
//         color: Colors.white,
//         borderRadius: BorderRadius.circular(16),
//         border: Border.all(color: AppColors.divider),
//       ),
//       child: Column(
//         crossAxisAlignment: CrossAxisAlignment.start,
//         children: [
//           Row(
//             mainAxisAlignment: MainAxisAlignment.spaceBetween,
//             children: [
//               Row(
//                 children: [
//                   const CircleAvatar(radius: 16, backgroundImage: AssetImage(ConstantImages.userIconImage)),
//                   const SizedBox(width: 10),
//                   Text(name, style: const TextStyle(fontSize: 14, fontWeight: FontWeight.w600)),
//                 ],
//               ),
//               Text(date, style: TextStyle(fontSize: 11, color: AppColors.textLight)),
//             ],
//           ),
//           const SizedBox(height: 10),
//           Row(
//             children: List.generate(5, (index) => Icon(Icons.star, color: index < rating.floor() ? Colors.amber : Colors.grey[300], size: 14)),
//           ),
//           const SizedBox(height: 8),
//           Text(review, style: TextStyle(fontSize: 13, color: AppColors.textMedium, height: 1.4)),
//         ],
//       ),
//     );
//   }
// }
