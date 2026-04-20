import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:ozie_solution_ui/app/color/app_colors.dart';
import 'package:ozie_solution_ui/app/utils/constant_images.dart';
import 'package:ozie_solution_ui/view/guest/app/guest_modules/home/widget/search_widget.dart';
import 'search_result_controller.dart';
import '../../../../../app/widgets/car_card.dart';

class SearchResultView extends GetView<SearchResultController> {
  const SearchResultView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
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
              Padding(
                padding: const EdgeInsets.fromLTRB(16, 16, 16, 0),
                child: Row(
                  children: [
                    GestureDetector(
                      onTap: Get.back,
                      child: Container(
                        width: 36,
                        height: 36,
                        decoration: BoxDecoration(
                          shape: BoxShape.circle,
                          border: Border.all(color: AppColors.divider),
                        ),
                        child: const Icon(
                          Icons.arrow_back_ios_new,
                          size: 15,
                          color: AppColors.textDark,
                        ),
                      ),
                    ),
                    const SizedBox(width: 10),

                    Expanded(
                      child: SearchWidget(
                        // controller: controller.searchController,
                        // onSubmitted: controller.goToSearchResult,
                        onFilterTap: controller.goToFilter,
                      ),
                    ),

                    // Expanded(
                    //   child: Container(
                    //     decoration: BoxDecoration(color: AppColors.inputBg, borderRadius: BorderRadius.circular(10)),
                    //     child: Obx(() => TextField(
                    //       controller: TextEditingController(text: controller.query.value),
                    //       style: const TextStyle(fontSize: 14),
                    //       decoration: const InputDecoration(
                    //         hintText: 'Search Cars...',
                    //         hintStyle: TextStyle(color: AppColors.textLight, fontSize: 14),
                    //         border: InputBorder.none,
                    //         contentPadding: EdgeInsets.symmetric(horizontal: 14, vertical: 12),
                    //         prefixIcon: Icon(Icons.search, color: AppColors.textLight, size: 20),
                    //       ),
                    //     )),
                    //   ),
                    // ),
                    // const SizedBox(width: 10),
                    // GestureDetector(
                    //   onTap: controller.goToFilter,
                    //   child: Container(
                    //     width: 40, height: 40,
                    //     decoration: BoxDecoration(color: AppColors.inputBg, borderRadius: BorderRadius.circular(10)),
                    //     child: const Icon(Icons.tune, size: 20, color: AppColors.textDark),
                    //   ),
                    // ),
                  ],
                ),
              ),
              Padding(
                padding: const EdgeInsets.fromLTRB(16, 12, 16, 8),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Obx(
                      () => Text(
                        'Results for "${controller.query.value}"',
                        style: const TextStyle(
                          fontSize: 14,
                          color: AppColors.textMedium,
                        ),
                      ),
                    ),
                    const Text(
                      '15 results found',
                      style: TextStyle(
                        fontSize: 12,
                        color: AppColors.primary,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                  ],
                ),
              ),
              Expanded(
                child: ListView.separated(
                  padding: const EdgeInsets.all(16),
                  itemCount: controller.results.length,
                  separatorBuilder: (_, __) => const SizedBox(height: 14),
                  itemBuilder: (_, i) => CarCard(
                    car: controller.results[i],
                    onViewDetails: () =>
                        controller.goToCarDetail(controller.results[i]),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
