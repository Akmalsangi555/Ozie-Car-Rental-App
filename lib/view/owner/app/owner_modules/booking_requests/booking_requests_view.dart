import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:ozie_solution_ui/app/color/app_colors.dart';
import 'package:ozie_solution_ui/app/theme/app_text_styles.dart';
import 'package:ozie_solution_ui/app/utils/constant_images.dart';
import 'booking_requests_controller.dart';

import 'package:flutter/material.dart';
import 'package:get/get.dart';

class BookingRequestsView extends GetView<BookingRequestsController> {
  const BookingRequestsView({super.key});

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
              // Header with Back Button
              Padding(
                padding: const EdgeInsets.fromLTRB(16, 12, 16, 12),
                child: Row(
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
                          'Booking Requests',
                          style: TextStyle(
                            fontSize: 20,
                            fontWeight: FontWeight.w600,
                            color: Colors.black87,
                          ),
                        ),
                      ),
                    ),
                    const SizedBox(width: 40), // Balance the layout
                  ],
                ),
              ),

              // Booking Requests List
              Expanded(
                child: ListView(
                  padding: const EdgeInsets.symmetric(horizontal: 20),
                  children: [
                    _bookingRequestCard(),
                    const SizedBox(height: 16),
                    _bookingRequestCard(),
                    const SizedBox(height: 40),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _bookingRequestCard() {
    return Container(
      margin: const EdgeInsets.only(bottom: 16),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.06),
            blurRadius: 12,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          ClipRRect(
            borderRadius: BorderRadius.circular(12),
            child: Image.asset(
              ConstantImages.carImage,
              height: 180,
              width: double.infinity,
              fit: BoxFit.cover,
            ),
          ),
          const SizedBox(height: 16),
          Row(
            children: [
              const Text(
                'Ayesha K.',
                style: TextStyle(
                  fontSize: 17,
                  fontWeight: FontWeight.w600,
                ),
              ),
              const SizedBox(width: 8),
              const Row(
                children: [
                  Icon(Icons.star, color: AppColors.primaryColor, size: 18),
                  Icon(Icons.star, color: AppColors.primaryColor, size: 18),
                  Icon(Icons.star, color: AppColors.primaryColor, size: 18),
                  Icon(Icons.star, color: AppColors.primaryColor, size: 18),
                  Icon(Icons.star, color: AppColors.primaryColor, size: 18),
                ],
              ),
            ],
          ),
          const SizedBox(height: 4),
          const Text(
            'PKR 27,000',
            style: TextStyle(
              fontSize: 16,
              fontWeight: FontWeight.w600,
              color: Colors.black87,
            ),
          ),
          const Text(
            'Mar 15 - Mar 20',
            style: TextStyle(
              fontSize: 14,
              color: Colors.black87,
            ),
          ),

          const SizedBox(height: 24),

          // Action Buttons - Exact order and style from screenshot
          _actionButton(
            text: 'Decline Booking',
            backgroundColor: Colors.transparent,
            textColor: Colors.black87,
            borderColor: Colors.grey.shade400,
            onTap: () {},
          ),
          const SizedBox(height: 10),

          _actionButton(
            text: 'Accept Booking',
            backgroundColor: AppColors.primaryColor,
            textColor: Colors.white,
            onTap: () {},
          ),
          const SizedBox(height: 10),

          _actionButton(
            text: 'Chat with Guest',
            backgroundColor: Colors.grey.shade800,
            textColor: Colors.white,
            onTap: () {},
          ),
        ],
      ),
    );
  }

  // Reusable Action Button
  Widget _actionButton({
    required String text,
    required Color backgroundColor,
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
          backgroundColor: backgroundColor,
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

// class BookingRequestsView extends GetView<BookingRequestsController> {
//   const BookingRequestsView({super.key});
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
//                           'Booking Requests',
//                           style: AppTextStyles.heading3,
//                         ),
//                       ),
//                     ),
//                     const SizedBox(width: 40),
//                   ],
//                 ),
//               ),
//               // Tabs
//               Obx(() => Padding(
//                 padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
//                 child: Row(
//                   children: controller.tabs.asMap().entries.map((e) {
//                     final isActive = e.key == controller.selectedTab.value;
//                     return Expanded(
//                       child: GestureDetector(
//                         onTap: () => controller.selectTab(e.key),
//                         child: Container(
//                           margin: const EdgeInsets.symmetric(horizontal: 4),
//                           padding: const EdgeInsets.symmetric(vertical: 10),
//                           decoration: BoxDecoration(
//                             color: isActive ? AppColors.primary : Colors.white.withOpacity(0.5),
//                             borderRadius: BorderRadius.circular(20),
//                             border: Border.all(color: isActive ? AppColors.primary : AppColors.divider),
//                           ),
//                           child: Center(
//                             child: Text(
//                               e.value,
//                               style: TextStyle(
//                                 fontSize: 13,
//                                 fontWeight: FontWeight.w600,
//                                 color: isActive ? Colors.white : AppColors.textMedium,
//                               ),
//                             ),
//                           ),
//                         ),
//                       ),
//                     );
//                   }).toList(),
//                 ),
//               )),
//               Expanded(
//                 child: ListView.builder(
//                   padding: const EdgeInsets.fromLTRB(20, 16, 20, 100),
//                   itemCount: 3,
//                   itemBuilder: (context, index) => _requestCard(),
//                 ),
//               ),
//             ],
//           ),
//         ),
//       ),
//     );
//   }
//
//   Widget _requestCard() {
//     return Container(
//       margin: const EdgeInsets.only(bottom: 16),
//       padding: const EdgeInsets.all(12),
//       decoration: BoxDecoration(
//         color: Colors.white,
//         borderRadius: BorderRadius.circular(16),
//         boxShadow: [BoxShadow(color: Colors.black.withOpacity(0.05), blurRadius: 10, offset: const Offset(0, 4))],
//       ),
//       child: Column(
//         children: [
//           Row(
//             children: [
//               ClipRRect(
//                 borderRadius: BorderRadius.circular(8),
//                 child: Image.asset(ConstantImages.carImage, width: 100, height: 70, fit: BoxFit.cover),
//               ),
//               const SizedBox(width: 12),
//               Expanded(
//                 child: Column(
//                   crossAxisAlignment: CrossAxisAlignment.start,
//                   children: [
//                     const Text('Tesla Model 3', style: TextStyle(fontSize: 14, fontWeight: FontWeight.w600)),
//                     const SizedBox(height: 4),
//                     Text('Oct 24 - Oct 28', style: TextStyle(fontSize: 12, color: AppColors.textMedium)),
//                     const SizedBox(height: 4),
//                     Row(
//                       children: [
//                         const CircleAvatar(radius: 8, backgroundImage: AssetImage(ConstantImages.userIconImage)),
//                         const SizedBox(width: 6),
//                         Text('John Doe', style: TextStyle(fontSize: 11, color: AppColors.textLight)),
//                       ],
//                     ),
//                   ],
//                 ),
//               ),
//               Column(
//                 crossAxisAlignment: CrossAxisAlignment.end,
//                 children: [
//                   const Text('\$450.00', style: TextStyle(fontSize: 16, fontWeight: FontWeight.w700, color: AppColors.primary)),
//                   Text('Total', style: TextStyle(fontSize: 10, color: AppColors.textLight)),
//                 ],
//               ),
//             ],
//           ),
//           const SizedBox(height: 12),
//           const Divider(color: AppColors.divider),
//           const SizedBox(height: 12),
//           Row(
//             children: [
//               Expanded(
//                 child: OutlinedButton(
//                   onPressed: () => controller.declineRequest('1'),
//                   style: OutlinedButton.styleFrom(
//                     side: const BorderSide(color: AppColors.divider),
//                     shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
//                   ),
//                   child: const Text('Decline', style: TextStyle(color: AppColors.textMedium)),
//                 ),
//               ),
//               const SizedBox(width: 12),
//               Expanded(
//                 child: ElevatedButton(
//                   onPressed: () => controller.acceptRequest('1'),
//                   style: ElevatedButton.styleFrom(
//                     backgroundColor: AppColors.primary,
//                     shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
//                   ),
//                   child: const Text('Accept', style: TextStyle(color: Colors.white)),
//                 ),
//               ),
//             ],
//           ),
//         ],
//       ),
//     );
//   }
// }
