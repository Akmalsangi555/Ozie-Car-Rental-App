import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:ozie_solution_ui/app/color/app_colors.dart';
import 'package:ozie_solution_ui/app/theme/app_text_styles.dart';
import 'package:ozie_solution_ui/app/utils/constant_images.dart';
import 'package:ozie_solution_ui/app/widgets/round_button.dart';
import 'earnings_controller.dart';

// class EarningsView extends GetView<EarningsController> {
//   const EarningsView({super.key});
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
//                 padding: const EdgeInsets.fromLTRB(16, 16, 16, 16),
//                 child: Row(
//                   children: [
//                     GestureDetector(
//                       onTap: () => Get.back(),
//                       child: Container(
//                         padding: const EdgeInsets.all(10),
//                         decoration: BoxDecoration(
//                           color: Colors.white,
//                           shape: BoxShape.circle,
//                           border: Border.all(color: AppColors.divider),
//                           boxShadow: [
//                             BoxShadow(
//                               color: Colors.black.withValues(alpha: 0.05),
//                               blurRadius: 8,
//                               offset: const Offset(0, 2),
//                             ),
//                           ],
//                         ),
//                         child: const Icon(
//                           Icons.arrow_back_ios_new,
//                           size: 18,
//                           color: AppColors.black,
//                         ),
//                       ),
//                     ),
//                     const Expanded(
//                       child: Center(
//                         child: Text(
//                           'Your Earnings',
//                           style: AppTextStyles.heading3,
//                         ),
//                       ),
//                     ),
//                     const SizedBox(width: 48), // balance the back button
//                   ],
//                 ),
//               ),
//
//               Expanded(
//                 child: SingleChildScrollView(
//                   padding: const EdgeInsets.fromLTRB(20, 8, 20, 40),
//                   child: Column(
//                     crossAxisAlignment: CrossAxisAlignment.start,
//                     children: [
//                       // Earnings Summary
//                       const Text(
//                         'Earnings Summary',
//                         style: TextStyle(
//                           fontSize: 15,
//                           fontWeight: FontWeight.w600,
//                           color: AppColors.textDark,
//                         ),
//                       ),
//                       const SizedBox(height: 12),
//                       Container(
//                         padding: const EdgeInsets.all(20),
//                         decoration: BoxDecoration(
//                           color: Colors.white,
//                           borderRadius: BorderRadius.circular(20),
//                           border: Border.all(color: AppColors.divider),
//                           boxShadow: [
//                             BoxShadow(
//                               color: Colors.black.withValues(alpha: 0.04),
//                               blurRadius: 10,
//                               offset: const Offset(0, 4),
//                             ),
//                           ],
//                         ),
//                         child: Column(
//                           children: [
//                             _summaryRow('Weekly Payouts', '\$${controller.weeklyPayout.value}'),
//                             const SizedBox(height: 16),
//                             _summaryRow('Upcoming Payouts', '\$${controller.upcomingPayout.value}'),
//                             const Padding(
//                               padding: EdgeInsets.symmetric(vertical: 16),
//                               child: Divider(color: AppColors.divider, thickness: 1),
//                             ),
//                             _summaryRow(
//                               'Total Earnings',
//                               '\$${controller.totalEarnings.value}',
//                               isTotal: true,
//                             ),
//                           ],
//                         ),
//                       ),
//
//                       const SizedBox(height: 28),
//
//                       // Linked Bank Account
//                       const Text(
//                         'Linked Bank Account',
//                         style: TextStyle(
//                           fontSize: 15,
//                           fontWeight: FontWeight.w600,
//                           color: AppColors.textDark,
//                         ),
//                       ),
//                       const SizedBox(height: 12),
//                       Container(
//                         padding: const EdgeInsets.all(20),
//                         decoration: BoxDecoration(
//                           color: Colors.white,
//                           borderRadius: BorderRadius.circular(20),
//                           border: Border.all(color: AppColors.divider),
//                           boxShadow: [
//                             BoxShadow(
//                               color: Colors.black.withValues(alpha: 0.04),
//                               blurRadius: 10,
//                               offset: const Offset(0, 4),
//                             ),
//                           ],
//                         ),
//                         child: Column(
//                           children: [
//                             _bankInfoRow('Bank Name', controller.bankName.value),
//                             const SizedBox(height: 14),
//                             _bankInfoRow('Account Holder', controller.accountHolder.value),
//                             const SizedBox(height: 14),
//                             _bankInfoRow('Account Number', controller.accountNumber.value),
//                           ],
//                         ),
//                       ),
//
//                       const SizedBox(height: 28),
//
//                       // Last Payout Date
//                       const Text(
//                         'Last Payout Date',
//                         style: TextStyle(
//                           fontSize: 15,
//                           fontWeight: FontWeight.w600,
//                           color: AppColors.textDark,
//                         ),
//                       ),
//                       const SizedBox(height: 12),
//                       Container(
//                         width: double.infinity,
//                         padding: const EdgeInsets.all(20),
//                         decoration: BoxDecoration(
//                           color: Colors.white,
//                           borderRadius: BorderRadius.circular(20),
//                           border: Border.all(color: AppColors.divider),
//                         ),
//                         child: Text(
//                           '24 Oct, 2025',
//                           style: TextStyle(
//                             fontSize: 16,
//                             fontWeight: FontWeight.w500,
//                             color: AppColors.textDark,
//                           ),
//                         ),
//                       ),
//
//                       const SizedBox(height: 40),
//
//                       // Withdraw Button
//                       RoundButton(
//                         title: 'Withdraw Earnings',
//                         onPressed: controller.withdraw,
//                         // You can enhance RoundButton or wrap it with padding/gradient if needed
//                       ),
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
//   Widget _summaryRow(String label, String value, {bool isTotal = false}) {
//     return Row(
//       mainAxisAlignment: MainAxisAlignment.spaceBetween,
//       children: [
//         Text(
//           label,
//           style: TextStyle(
//             fontSize: isTotal ? 16 : 14,
//             fontWeight: isTotal ? FontWeight.w600 : FontWeight.w500,
//             color: AppColors.textDark,
//           ),
//         ),
//         Text(
//           value,
//           style: TextStyle(
//             fontSize: isTotal ? 24 : 17,
//             fontWeight: isTotal ? FontWeight.w700 : FontWeight.w600,
//             color: isTotal ? AppColors.primary : AppColors.textDark,
//           ),
//         ),
//       ],
//     );
//   }
//
//   Widget _bankInfoRow(String label, String value) {
//     return Row(
//       mainAxisAlignment: MainAxisAlignment.spaceBetween,
//       children: [
//         Text(
//           label,
//           style: const TextStyle(
//             fontSize: 13,
//             color: AppColors.textLight,
//           ),
//         ),
//         Text(
//           value,
//           style: const TextStyle(
//             fontSize: 14,
//             fontWeight: FontWeight.w500,
//             color: AppColors.textDark,
//           ),
//         ),
//       ],
//     );
//   }
// }

class EarningsView extends GetView<EarningsController> {
  const EarningsView({super.key});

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
                padding: const EdgeInsets.fromLTRB(16, 16, 16, 16),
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
                          'Your Earnings',
                          style: AppTextStyles.heading3,
                        ),
                      ),
                    ),
                    const SizedBox(width: 48),
                  ],
                ),
              ),

              // Scrollable content
              Expanded(
                child: SingleChildScrollView(
                  padding: const EdgeInsets.fromLTRB(20, 8, 20, 24),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      // ── Earning Summary ──────────────────────────────
                      const Text(
                        'Earning Summary',
                        style: TextStyle(
                          fontSize: 15,
                          fontWeight: FontWeight.w600,
                          color: AppColors.textDark,
                        ),
                      ),
                      const SizedBox(height: 12),
                      Container(
                        padding: const EdgeInsets.all(20),
                        decoration: BoxDecoration(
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
                        ),
                        child: Column(
                          children: [
                            _summaryRow(
                              'This Month',
                              '\$${450}',
                            ),
                            const SizedBox(height: 14),
                            _summaryRow(
                              'Pending Payouts',
                              '\$${00}',
                            ),
                            const SizedBox(height: 14),
                            _summaryRow(
                              '${00} trips completed',
                              '${12} trips completed',
                            ),
                            const Padding(
                              padding: EdgeInsets.symmetric(vertical: 10),
                              child: Divider(
                                  color: AppColors.divider, thickness: 1),
                            ),
                            _summaryRow(
                              'Total Earnings',
                              '\$${controller.totalEarnings.value}',
                              isTotal: true,
                            ),
                          ],
                        ),
                      ),

                      const SizedBox(height: 28),

                      // ── Linked Bank Account ──────────────────────────
                      const Text(
                        'Linked Bank Account',
                        style: TextStyle(
                          fontSize: 15,
                          fontWeight: FontWeight.w600,
                          color: AppColors.textDark,
                        ),
                      ),
                      const SizedBox(height: 12),
                      Container(
                        padding: const EdgeInsets.all(20),
                        decoration: BoxDecoration(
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
                        ),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            _bankInfoRow(
                                'Bank Name', controller.bankName.value),
                            const SizedBox(height: 14),
                            _bankInfoRow('Account Holder',
                                controller.accountHolder.value),
                            const SizedBox(height: 14),
                            _bankInfoRow('Account Number',
                                controller.accountNumber.value),
                            const Padding(
                              padding: EdgeInsets.symmetric(vertical: 10),
                              child: Divider(
                                  color: AppColors.divider, thickness: 1),
                            ),
                            const Text(
                              'Your earnings will be transferred to this bank account.',
                              style: TextStyle(
                                fontSize: 12,
                                color: AppColors.textLight,
                              ),
                            ),
                          ],
                        ),
                      ),

                      const SizedBox(height: 28),

                      // ── Last Payout Date ─────────────────────────────
                      const Text(
                        'Last Payout Date',
                        style: TextStyle(
                          fontSize: 15,
                          fontWeight: FontWeight.w600,
                          color: AppColors.textDark,
                        ),
                      ),
                      const SizedBox(height: 12),
                      Container(
                        width: double.infinity,
                        padding: const EdgeInsets.all(20),
                        decoration: BoxDecoration(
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
                        ),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            _bankInfoRow('Date', '24 Oct, 2025',),
                            const Padding(
                              padding: EdgeInsets.symmetric(vertical: 10),
                              child: Divider(
                                  color: AppColors.divider, thickness: 1),
                            ),
                            const Text(
                              'Your most recent payout was successfully transferred.',
                              style: TextStyle(
                                fontSize: 12,
                                color: AppColors.textLight,
                              ),
                            ),
                          ],
                        ),
                      ),

                      const SizedBox(height: 16),
                    ],
                  ),
                ),
              ),

              // ── Fixed Withdraw Button ────────────────────────────────
              Padding(
                padding: const EdgeInsets.fromLTRB(20, 8, 20, 24),
                child: RoundButton(
                  title: 'Withdraw Earnings',
                  onPressed: controller.withdraw,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _summaryRow(String label, String value, {bool isTotal = false}) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(
          label,
          style: TextStyle(
            fontSize: 14,
            fontWeight:FontWeight.w400,
            color: AppColors.textLight,
          ),
        ),
        Text(
          value,
          style: TextStyle(
            fontSize: isTotal ? 16 : 14,
            fontWeight: isTotal ? FontWeight.w700 : FontWeight.w500,
            color: AppColors.textDark,
          ),
        ),
      ],
    );
  }

  Widget _bankInfoRow(String label, String value) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(
          label,
          style: const TextStyle(
            fontSize: 13,
            color: AppColors.textLight,
          ),
        ),
        Text(
          value,
          style: const TextStyle(
            fontSize: 14,
            fontWeight: FontWeight.w500,
            color: AppColors.textDark,
          ),
        ),
      ],
    );
  }
}
