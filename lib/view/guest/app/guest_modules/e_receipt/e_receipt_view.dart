import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:ozie_solution_ui/app/color/app_colors.dart';
import 'package:ozie_solution_ui/app/utils/constant_images.dart';
import 'package:ozie_solution_ui/app/widgets/round_button.dart';
import 'e_receipt_controller.dart';

class EReceiptView extends GetView<EReceiptController> {
  const EReceiptView({super.key});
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
                padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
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
                          'E-Receipt',
                          style: TextStyle(
                            fontSize: 18,
                            fontWeight: FontWeight.w600,
                            color: AppColors.textDark,
                          ),
                        ),
                      ),
                    ),
                    const SizedBox(width: 40),
                  ],
                ),
              ),
            ),

            Expanded(
              child: SingleChildScrollView(
                padding: const EdgeInsets.fromLTRB(20, 16, 20, 100),
                child: Column(
                  children: [
                    // Barcode area
                    Container(
                      width: double.infinity, height: 100,
                      decoration: BoxDecoration(
                        color: Colors.white, 
                        borderRadius: BorderRadius.circular(12),
                        border: Border.all(color: Colors.grey.shade100),
                        boxShadow: [
                          BoxShadow(
                            color: Colors.black.withValues(alpha: 0.02),
                            blurRadius: 10,
                            offset: const Offset(0, 4),
                          ),
                        ],
                      ),
                      child: ClipRRect(
                        borderRadius: BorderRadius.circular(12),
                        child: CustomPaint(painter: _BarcodePainter()),
                      ),
                    ),
                    const SizedBox(height: 20),

                    Container(
                      padding: const EdgeInsets.all(16),
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(12),
                        border: Border.all(color: AppColors.textColorBlack.withValues(alpha: 0.15)),
                      ),
                      child: Column(
                        children: [
                          _receiptRow('Car', 'BMW X5'),
                          const SizedBox(height: 12),
                          _receiptRow('Type', 'Sedan'),
                          const SizedBox(height: 12),
                          _receiptRow('Seats', '5'),
                        ],
                      ),
                    ),
                    const SizedBox(height: 20),
                    Container(
                      padding: const EdgeInsets.all(16),
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(12),
                        border: Border.all(color: AppColors.textColorBlack.withValues(alpha: 0.15)),
                      ),
                      child: Column(
                        children: [
                          _receiptRow('Pic-up Date & Time', 'March 12 | 10:00 AM'),
                          const SizedBox(height: 12),
                          _receiptRow('Return Date & Time', 'March 14 | 10:00 AM'),
                        ],
                      ),
                    ),
                    const SizedBox(height: 20),
                    Container(
                      padding: const EdgeInsets.all(16),
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(12),
                        border: Border.all(color: AppColors.textColorBlack.withValues(alpha: 0.15)),
                      ),
                      child: Column(
                        children: [
                          _receiptRow('Amount', '\$45.00 / day'),
                          const SizedBox(height: 12),
                          _receiptRow('Total Days', '2'),
                          const SizedBox(height: 12),
                          _receiptRow('Fees', '\$20.00'),
                          const Divider(height: 32, color: AppColors.divider),
                          _receiptRow('Total', '\$110.00', bold: true),
                        ],
                      ),
                    ),


                  ],
                ),
              ),
            ),
            RoundButton(
              title: 'Download E-Receipt',
              onPressed: (){},
            ),
            const SizedBox(height: 60),
          ],
        ),
      ),
      // bottomSheet: Container(
      //   padding: const EdgeInsets.fromLTRB(20, 12, 20, 28),
      //   decoration: const BoxDecoration(
      //     color: Colors.transparent,
      //   ),
      //   child: PrimaryButton(label: 'Download E-Receipt', onTap: () {}),
      // ),
    );
  }

  Widget _receiptRow(String label, String value, {bool bold = false}) => Row(
    mainAxisAlignment: MainAxisAlignment.spaceBetween,
    children: [
      Text(label, style: const TextStyle(fontSize: 14, color: Colors.grey, fontWeight: FontWeight.w500)),
      Text(value, style: TextStyle(fontSize: 14, fontWeight: bold ? FontWeight.bold : FontWeight.w600, color: AppColors.textDark)),
    ],
  );
}

class _BarcodePainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()..color = Colors.black;
    final rng = [2,5,1,3,2,1,4,2,5,1,2,3,1,2,4,5,1,2,3,2,1,4,2,3,1,2,3,4,1,2,5];
    double x = 16;
    for (final w in rng) {
      if (x + w > size.width - 16) break;
      canvas.drawRect(Rect.fromLTWH(x, 16, w.toDouble(), size.height - 32), paint);
      x += w + 3;
    }
  }
  @override
  bool shouldRepaint(_) => false;
}
