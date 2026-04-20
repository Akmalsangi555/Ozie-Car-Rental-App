
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:ozie_solution_ui/app/color/app_colors.dart';
import 'package:ozie_solution_ui/app/theme/app_text_styles.dart';
import 'package:ozie_solution_ui/app/utils/constant_images.dart';

class BrandsWidget extends StatelessWidget {
  final List<String> brands;
  final RxString selectedBrand;
  final Function(String) onSelect;

  const BrandsWidget({
    super.key,
    required this.brands,
    required this.selectedBrand,
    required this.onSelect,
  });

  @override
  Widget build(BuildContext context) {
    return Obx(() => SingleChildScrollView(
      scrollDirection: Axis.horizontal,
      padding: const EdgeInsets.symmetric(horizontal: 16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            "Brands",
            style: AppTextStyles.subtitle.copyWith(
                color: AppColors.textColorBlack,
                fontWeight: FontWeight.w400
            ),
          ),
          SizedBox(height: 10),
          Row(
            children: brands.map((brand) {
              final isSelected = selectedBrand.value == brand;

              return Padding(
                padding: const EdgeInsets.only(right: 8),
                child: GestureDetector(
                  onTap: () => onSelect(brand),
                  child: Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 16,
                      vertical: 8,
                    ),
                    decoration: BoxDecoration(
                      color: isSelected ?
                      AppColors.black : Colors.white,
                      borderRadius: BorderRadius.circular(20),
                      border: Border.all(
                        color: isSelected ?
                        AppColors.black : AppColors.divider,
                      ),
                    ),
                    child: Row(
                      children: [
                        // Image.asset(ConstantImages.carImage, height: 15, width: 15,
                        //   color: isSelected ? Colors.white : AppColors.textMedium,),
                        Text(
                          brand,
                          style: TextStyle(
                            fontSize: 13,
                            fontWeight: FontWeight.w500,
                            color: isSelected ?
                            Colors.white : AppColors.textMedium,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              );
            }).toList(),
          ),
        ],
      ),
    ));
  }
}
