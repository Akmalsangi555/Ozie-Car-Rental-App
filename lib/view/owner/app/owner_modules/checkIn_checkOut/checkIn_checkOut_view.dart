
import 'package:get/get.dart';
import 'package:flutter/material.dart';
import 'checkIn_checkOut_controller.dart';
import 'package:ozie_solution_ui/app/color/app_colors.dart';
import 'package:ozie_solution_ui/app/theme/app_text_styles.dart';
import 'package:ozie_solution_ui/app/utils/constant_images.dart';

class CheckinCheckoutView extends GetView<CheckinCheckoutController> {
  const CheckinCheckoutView({super.key});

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
              _buildHeader(),
              Expanded(
                child: SingleChildScrollView(
                  padding: const EdgeInsets.fromLTRB(20, 8, 20, 40),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      _buildCheckInDetails(),
                      const SizedBox(height: 20),
                      _buildCheckOutDetails(),
                      const SizedBox(height: 20),
                      _buildReportIssue(),
                      const SizedBox(height: 20),
                      _buildTripReview(),
                      const SizedBox(height: 28),
                      _buildSubmitButton(),
                      const SizedBox(height: 14),
                      _buildSkipButton(),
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

  // ── Header ──────────────────────────────────────────────────────────────────

  Widget _buildHeader() {
    return Padding(
      padding: const EdgeInsets.fromLTRB(16, 16, 16, 8),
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
                'Trip Inspection',
                style: AppTextStyles.heading3,
              ),
            ),
          ),
          const SizedBox(width: 48),
        ],
      ),
    );
  }

  // ── Check-In Details ────────────────────────────────────────────────────────

  Widget _buildCheckInDetails() {
    return Container(
      padding: EdgeInsets.all(16),
      decoration: BoxDecoration(
          color: AppColors.textColorWhite,
          borderRadius: BorderRadius.circular(10)
      ),

      child: Obx(() => Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text('Check-In Details',
              style: AppTextStyles.subtitle.copyWith( fontSize: 20,
                  fontWeight: FontWeight.w600)),
          const SizedBox(height: 4),
          Text('Review the vehicle condition before the trip ends.',
              style: AppTextStyles.bodyLarge.copyWith(color: AppColors.textColorBlack)),
          const SizedBox(height: 20),
          Row(
            children: [
              Expanded(child: _infoBox('Fuel Level', controller.fuelLevel.value)),
              const SizedBox(width: 12),
              Expanded(child: _infoBox('Odometer Reading', controller.odometer.value)),
            ],
          ),
          const SizedBox(height: 20),
          Container(
              padding: EdgeInsets.all(16),
              decoration: BoxDecoration(
                  color: AppColors.textColorWhite,
                  borderRadius: BorderRadius.circular(10),
                  border: Border.all(color: AppColors.textColorBlack.withValues(alpha: 0.15))
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text('Uploaded Return Photos', style: AppTextStyles.bodyMedium.copyWith(fontWeight: FontWeight.w500)),

                  const SizedBox(height: 12),
                  GridView.count(
                    shrinkWrap: true,
                    physics: const NeverScrollableScrollPhysics(),
                    crossAxisCount: 2,
                    crossAxisSpacing: 12,
                    mainAxisSpacing: 12,
                    childAspectRatio: 1.5,
                    children: const [
                      _PhotoSlot(label: 'Front View'),
                      _PhotoSlot(label: 'Back View'),
                      _PhotoSlot(label: 'Front Interior'),
                      _PhotoSlot(label: 'Back Interior'),
                    ],
                  ),
                ],
              )),

          const SizedBox(height: 20),
          Container(
              padding: EdgeInsets.all(10),
              decoration: BoxDecoration(
                  color: AppColors.textColorWhite,
                  borderRadius: BorderRadius.circular(10),
                  border: Border.all(color: AppColors.textColorBlack.withValues(alpha: 0.15))
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text('Guest Notes', style: AppTextStyles.bodyMedium.copyWith(fontWeight: FontWeight.w500)),

                  const SizedBox(height: 8),
                  Text(controller.guestNotes.value,
                      style: AppTextStyles.bodyMedium.copyWith(color: AppColors.textMedium)),
                ],
              )),

        ],
      )),
    );
  }

  // ── Check-Out Details ───────────────────────────────────────────────────────

  Widget _buildCheckOutDetails() {
    return Container(
      padding: EdgeInsets.all(16),
      decoration: BoxDecoration(
          color: AppColors.textColorWhite,
          borderRadius: BorderRadius.circular(10)
      ),

      child: Obx(() => Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text('Check-Out Details',
              style: AppTextStyles.subtitle.copyWith( fontSize: 20,
                  fontWeight: FontWeight.w600)),
          const SizedBox(height: 4),
          Text('Review the vehicle condition before the trip ends.',
              style: AppTextStyles.bodyLarge.copyWith(color: AppColors.textColorBlack)),
          const SizedBox(height: 20),
          Row(
            children: [
              Expanded(child: _infoBox('Fuel Level', controller.fuelLevel.value)),
              const SizedBox(width: 12),
              Expanded(child: _infoBox('Odometer Reading', controller.odometer.value)),
            ],
          ),
          const SizedBox(height: 20),
          Container(
              padding: EdgeInsets.all(16),
              decoration: BoxDecoration(
                  color: AppColors.textColorWhite,
                  borderRadius: BorderRadius.circular(10),
                  border: Border.all(color: AppColors.textColorBlack.withValues(alpha: 0.15))
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text('Uploaded Return Photos', style: AppTextStyles.bodyMedium.copyWith(fontWeight: FontWeight.w500)),

                  const SizedBox(height: 12),
                  GridView.count(
                    shrinkWrap: true,
                    physics: const NeverScrollableScrollPhysics(),
                    crossAxisCount: 2,
                    crossAxisSpacing: 12,
                    mainAxisSpacing: 12,
                    childAspectRatio: 1.5,
                    children: const [
                      _PhotoSlot(label: 'Front View'),
                      _PhotoSlot(label: 'Back View'),
                      _PhotoSlot(label: 'Front Interior'),
                      _PhotoSlot(label: 'Back Interior'),
                    ],
                  ),
                ],
              )),

          const SizedBox(height: 20),
          Container(
              padding: EdgeInsets.all(10),
              decoration: BoxDecoration(
                  color: AppColors.textColorWhite,
                  borderRadius: BorderRadius.circular(10),
                  border: Border.all(color: AppColors.textColorBlack.withValues(alpha: 0.15))
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text('Guest Notes', style: AppTextStyles.bodyMedium.copyWith(fontWeight: FontWeight.w500)),

                  const SizedBox(height: 8),
                  Text(controller.guestNotes.value,
                      style: AppTextStyles.bodyMedium.copyWith(color: AppColors.textMedium)),
                ],
              )),

        ],
      )),
    );
  }

  // ── Report an Issue ─────────────────────────────────────────────────────────

  Widget _buildReportIssue() {
    return _sectionCard(
      title: 'Report an Issue (Optional)',
      subtitle: 'Select any issues encountered during the trip.',
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Obx(() => _checkboxItem(
            label: 'Vehicle Damage',
            value: controller.issueVehicleDamage.value,
            onChanged: (v) => controller.issueVehicleDamage.value = v ?? false,
          )),
          Obx(() => _checkboxItem(
            label: 'Smoking Violation',
            value: controller.issueSmoking.value,
            onChanged: (v) => controller.issueSmoking.value = v ?? false,
          )),
          // Obx(() => _checkboxItem(
          //   label: 'Late Return',
          //   value: controller.issueeLateReturn.value,
          //   onChanged: (v) => controller.issueLateReturn.value = v ?? false,
          // )),
          Obx(() => _checkboxItem(
            label: 'Excessive Dirt / Cleaning Required',
            value: controller.issueExcessiveDirt.value,
            onChanged: (v) => controller.issueExcessiveDirt.value = v ?? false,
          )),
          const SizedBox(height: 14),
          _subLabel('Notes'),
          const SizedBox(height: 8),
          _inputField(
            hint: 'Describe the issue if any damage or rule violation occurred.',
            onChanged: (v) => controller.issueNotes.value = v,
            maxLines: 3,
          ),
          const SizedBox(height: 8),
          const Text(
            'Add additional details about the issue (min 20 characters)',
            style: TextStyle(fontSize: 11, color: AppColors.textLight),
          ),
        ],
      ),
    );
  }

  // ── Trip Review ─────────────────────────────────────────────────────────────

  Widget _buildTripReview() {
    return _sectionCard(
      title: 'Trip Review',
      subtitle: 'Rate your guest and share your experience.',
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _subLabel('Rate Your Guest'),
          const SizedBox(height: 10),
          Obx(() => Row(
            children: List.generate(5, (i) {
              final filled = i < controller.guestRating.value;
              return GestureDetector(
                onTap: () => controller.setGuestRating(i + 1.0),
                child: Padding(
                  padding: const EdgeInsets.only(right: 4),
                  child: Icon(
                    filled ? Icons.star_rounded : Icons.star_outline_rounded,
                    color: filled ? AppColors.primary : AppColors.divider,
                    size: 32,
                  ),
                ),
              );
            }),
          )),
          const SizedBox(height: 16),
          _subLabel('Write a Review'),
          const SizedBox(height: 8),
          _inputField(
            hint: 'Share your experience with the guest.',
            onChanged: (v) => controller.reviewText.value = v,
            maxLines: 3,
          ),
        ],
      ),
    );
  }

  // ── Submit / Skip ───────────────────────────────────────────────────────────

  Widget _buildSubmitButton() {
    return SizedBox(
      width: double.infinity,
      height: 52,
      child: ElevatedButton(
        onPressed: controller.submitTripReview,
        style: ElevatedButton.styleFrom(
          backgroundColor: AppColors.primary,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(30),
          ),
          elevation: 0,
        ),
        child: const Text(
          'Submit Trip Review',
          style: TextStyle(
            fontSize: 15,
            fontWeight: FontWeight.w600,
            color: Colors.white,
          ),
        ),
      ),
    );
  }

  Widget _buildSkipButton() {
    return Center(
      child: GestureDetector(
        onTap: controller.skipForNow,
        child: const Text(
          'Skip For Now',
          style: TextStyle(
            fontSize: 14,
            fontWeight: FontWeight.w500,
            color: AppColors.textDark,
          ),
        ),
      ),
    );
  }

  // ── Reusable Widgets ────────────────────────────────────────────────────────

  Widget _sectionCard({
    required String title,
    required String subtitle,
    required Widget child,
  }) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(16),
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
          Text(
            title,
            style: const TextStyle(
              fontSize: 15,
              fontWeight: FontWeight.w600,
              color: AppColors.textDark,
            ),
          ),
          const SizedBox(height: 4),
          Text(
            subtitle,
            style: const TextStyle(
              fontSize: 12,
              color: AppColors.textLight,
            ),
          ),
          const SizedBox(height: 16),
          const Divider(color: AppColors.divider, thickness: 1, height: 1),
          const SizedBox(height: 16),
          child,
        ],
      ),
    );
  }

  Widget _infoBox(String label, String value) => Container(
    padding: const EdgeInsets.all(14),
    decoration: BoxDecoration(
      color: Colors.white.withValues(alpha: 0.5),
      border: Border.all(color: AppColors.textColorBlack.withValues(alpha: 0.15)),
      borderRadius: BorderRadius.circular(10),
    ),
    child: Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(label, style: AppTextStyles.bodySmall.copyWith(color: AppColors.textColorBlack)),
        const SizedBox(height: 4),
        Text(value, style: AppTextStyles.bodyMedium.copyWith(fontWeight: FontWeight.w600)),
      ],
    ),
  );

  Widget _subLabel(String label) {
    return Text(
      label,
      style: const TextStyle(
        fontSize: 13,
        fontWeight: FontWeight.w600,
        color: AppColors.textDark,
      ),
    );
  }

  Widget _checkboxItem({
    required String label,
    required bool value,
    required ValueChanged<bool?> onChanged,
  }) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 4),
      child: Row(
        children: [
          SizedBox(
            width: 24,
            height: 24,
            child: Checkbox(
              value: value,
              onChanged: onChanged,
              activeColor: AppColors.primary,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(4),
              ),
              side: const BorderSide(color: AppColors.textLight, width: 1.5),
            ),
          ),
          const SizedBox(width: 10),
          Text(
            label,
            style: const TextStyle(fontSize: 13, color: AppColors.textDark),
          ),
        ],
      ),
    );
  }

  Widget _inputField({
    required String hint,
    required ValueChanged<String> onChanged,
    int maxLines = 1,
  }) {
    return TextField(
      onChanged: onChanged,
      maxLines: maxLines,
      style: const TextStyle(fontSize: 13, color: AppColors.textDark),
      decoration: InputDecoration(
        hintText: hint,
        hintStyle: const TextStyle(fontSize: 13, color: AppColors.textLight),
        filled: true,
        fillColor: const Color(0xFFF9F9F9),
        contentPadding: const EdgeInsets.all(12),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: const BorderSide(color: AppColors.divider),
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: const BorderSide(color: AppColors.divider),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: BorderSide(color: AppColors.primary, width: 1.5),
        ),
      ),
    );
  }
}

class _PhotoSlot extends StatelessWidget {
  final String label;
  const _PhotoSlot({required this.label});
  @override
  Widget build(BuildContext context) => Container(
    decoration: BoxDecoration(
      border: Border.all(color: AppColors.textColorBlack.withValues(alpha: 0.15)),
      borderRadius: BorderRadius.circular(10),
    ),
    child: Center(
      child: Text(label, style:
      AppTextStyles.bodySmall.copyWith(color: AppColors.textColorBlack)
      ),
    ),
  );
}