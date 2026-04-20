import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:ozie_solution_ui/app/color/app_colors.dart';
import 'package:ozie_solution_ui/app/widgets/primary_button.dart';
import 'filter_controller.dart';

class FilterBottomSheet extends GetView<FilterController> {
  const FilterBottomSheet({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: const BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          const SizedBox(height: 12),
          Container(
            width: 40,
            height: 4,
            decoration: BoxDecoration(
              color: Colors.grey[300],
              borderRadius: BorderRadius.circular(2),
            ),
          ),
          const SizedBox(height: 20),
          const Text(
            'Sort & Filter',
            style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 10),
          const Divider(),
          Flexible(
            child: SingleChildScrollView(
              padding: const EdgeInsets.all(20),
              child: Obx(() => Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  _sectionTitle('Car Brands'),
                  const SizedBox(height: 10),
                  Wrap(
                    spacing: 8, runSpacing: 8,
                    children: controller.brands.map((b) => _chip(b, controller.selectedBrand.value == b, () => controller.selectedBrand.value = b)).toList(),
                  ),
                  const SizedBox(height: 20),
                  _sectionTitle('Car Condition'),
                  const SizedBox(height: 10),
                  Row(
                    children: controller.conditions.map((c) => Padding(
                      padding: const EdgeInsets.only(right: 8),
                      child: _chip(c, controller.selectedCondition.value == c, () => controller.selectedCondition.value = c),
                    )).toList(),
                  ),
                  const SizedBox(height: 20),
                  _sectionTitle('Price Range'),
                  const SizedBox(height: 4),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text('\$${controller.priceRange.value.start.toInt()}', style: const TextStyle(fontSize: 13, fontWeight: FontWeight.w600)),
                      Text('\$${controller.priceRange.value.end.toInt()}', style: const TextStyle(fontSize: 13, fontWeight: FontWeight.w600)),
                    ],
                  ),
                  RangeSlider(
                    values: controller.priceRange.value,
                    min: 0, max: 2000,
                    activeColor: AppColors.textColorBlack.withValues(alpha: 0.5),
                    inactiveColor: AppColors.divider,
                    onChanged: (v) => controller.priceRange.value = v,
                  ),
                  const SizedBox(height: 16),
                  _sectionTitle('Sort by'),
                  const SizedBox(height: 10),
                  SingleChildScrollView(
                    scrollDirection: Axis.horizontal,
                    child: Row(
                      children: controller.sortOptions.map((s) => Padding(
                        padding: const EdgeInsets.only(right: 8),
                        child: _chip(s, controller.sortBy.value == s, () => controller.sortBy.value = s),
                      )).toList(),
                    ),
                  ),
                  const SizedBox(height: 20),
                  _sectionTitle('Rating'),
                  const SizedBox(height: 10),
                  Row(
                    children: controller.ratings.map((r) => Padding(
                      padding: const EdgeInsets.only(right: 8),
                      child: _ratingChip(r, controller.selectedRating.value == r, () => controller.selectedRating.value = r),
                    )).toList(),
                  ),
                  const SizedBox(height: 40),
                  Row(
                    children: [
                      Expanded(
                        child: GestureDetector(
                          onTap: controller.reset,
                          child: Container(
                            height: 45,
                            decoration: BoxDecoration(
                              color: AppColors.textColorBlack.withValues(alpha: 0.15),
                              border: Border.all(color: AppColors.divider),
                              borderRadius: BorderRadius.circular(26),
                            ),
                            child: const Center(child: Text('Reset', style: TextStyle(fontSize: 15, fontWeight: FontWeight.w600, color: AppColors.textDark))),
                          ),
                        ),
                      ),
                      const SizedBox(width: 12),
                      Expanded(child: PrimaryButton(
                        label: 'Apply',
                        onTap: controller.apply,
                        color: AppColors.textColorBlack,
                        height: 45,
                      )),
                    ],
                  ),
                  const SizedBox(height: 40),

                ],
              )),
            ),
          ),
        ],
      ),
    );
  }

  Widget _sectionTitle(String t) => Text(t, style: const TextStyle(fontSize: 15, fontWeight: FontWeight.w600, color: AppColors.textDark));

  Widget _chip(String label, bool active, VoidCallback onTap) => GestureDetector(
    onTap: onTap,
    child: Container(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 5),
      decoration: BoxDecoration(
        color: active ? AppColors.black : Colors.white,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: active ? AppColors.black : AppColors.divider),
      ),
      child: Text(label, style: TextStyle(fontSize: 13, color: active ? Colors.white : AppColors.textMedium, fontWeight: FontWeight.w500)),
    ),
  );

  Widget _ratingChip(String label, bool active, VoidCallback onTap) => GestureDetector(
    onTap: onTap,
    child: Container(
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
      decoration: BoxDecoration(
        color: active ? AppColors.black : Colors.white,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: active ? AppColors.black : AppColors.divider),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          if (label != 'All') const Icon(Icons.star, size: 13, color: AppColors.starColor),
          const SizedBox(width: 4),
          Text(label, style: TextStyle(fontSize: 13, color: active ? Colors.white : AppColors.textMedium)),
        ],
      ),
    ),
  );
}
