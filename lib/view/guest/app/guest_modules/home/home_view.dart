import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:ozie_solution_ui/app/color/app_colors.dart';
import 'package:ozie_solution_ui/app/routes/app_routes.dart';
import 'package:ozie_solution_ui/app/theme/app_text_styles.dart';
import 'package:ozie_solution_ui/app/utils/constant_images.dart';
import 'package:ozie_solution_ui/app/widgets/car_card.dart';
import 'package:ozie_solution_ui/app/widgets/section_header.dart';
import 'home_controller.dart';
import 'widget/brands_widget.dart';
import 'widget/search_widget.dart';

class HomeView extends GetView<HomeController> {
  const HomeView({super.key});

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
          child: SingleChildScrollView(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 20),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      SizedBox(height: 20),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          const Text(
                            'Hi Welcome',
                            style: TextStyle(
                              fontSize: 13,
                              color: AppColors.textMedium,
                            ),
                          ),
                          Container(
                            width: 38,
                            height: 38,
                            decoration: BoxDecoration(
                              color: Colors.white.withValues(alpha: 0.8),
                              shape: BoxShape.circle,
                            ),
                            child: const Icon(
                              Icons.notifications_outlined,
                              size: 20,
                              color: AppColors.textDark,
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 6),
                      Text(
                        'Find Your\nPerfect Ride',
                        style: AppTextStyles.heading1.copyWith(
                            color: AppColors.textColorBlack,
                            fontWeight: FontWeight.w400),
                      ),
                      const SizedBox(height: 20),
                      SearchWidget(
                        // controller: controller.searchController,
                        onSubmitted: controller.goToSearchResult,
                        onFilterTap: controller.goToFilter,
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 20),
                // Brands section
                BrandsWidget(
                  brands: controller.brands,
                  selectedBrand: controller.selectedBrand,
                  onSelect: controller.selectBrand,
                ),
                // Padding(
                //   padding: const EdgeInsets.symmetric(horizontal: 20),
                //   child: SectionHeader(
                //     title: 'Brands',
                //     actionText: 'See All',
                //     onAction: () {},
                //   ),
                // ),
                // const SizedBox(height: 12),
                // Obx(
                //   () => SingleChildScrollView(
                //     scrollDirection: Axis.horizontal,
                //     padding: const EdgeInsets.symmetric(horizontal: 16),
                //     child: Row(
                //       children: controller.brands
                //           .map(
                //             (brand) => Padding(
                //               padding: const EdgeInsets.only(right: 8),
                //               child: GestureDetector(
                //                 onTap: () => controller.selectBrand(brand),
                //                 child: Container(
                //                   padding: const EdgeInsets.symmetric(
                //                     horizontal: 16,
                //                     vertical: 8,
                //                   ),
                //                   decoration: BoxDecoration(
                //                     color:
                //                         controller.selectedBrand.value == brand
                //                         ? AppColors.black
                //                         : Colors.white,
                //                     borderRadius: BorderRadius.circular(20),
                //                     border: Border.all(
                //                       color:
                //                           controller.selectedBrand.value ==
                //                               brand
                //                           ? AppColors.black
                //                           : AppColors.divider,
                //                     ),
                //                   ),
                //                   child: Text(
                //                     brand,
                //                     style: TextStyle(
                //                       fontSize: 13,
                //                       fontWeight: FontWeight.w500,
                //                       color:
                //                           controller.selectedBrand.value ==
                //                               brand
                //                           ? Colors.white
                //                           : AppColors.textMedium,
                //                     ),
                //                   ),
                //                 ),
                //               ),
                //             ),
                //           )
                //           .toList(),
                //     ),
                //   ),
                // ),

                const SizedBox(height: 24),
                // Popular section
                // Obx(() => PopularCarsWidget(
                //   cars: controller.filteredCars,
                //   onViewDetails: controller.goToCarDetail,
                // )),
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 20),
                  child: SectionHeader(
                    title: 'Popular',
                    actionText: 'See All',
                    onAction: () =>
                        Get.toNamed(Routes.searchResult, arguments: 'All'),
                  ),
                ),
                const SizedBox(height: 12),
                Obx(
                  () => ListView.separated(
                    shrinkWrap: true,
                    physics: const NeverScrollableScrollPhysics(),
                    padding: const EdgeInsets.symmetric(horizontal: 20),
                    itemCount: controller.filteredCars.length,
                    separatorBuilder: (_, __) => const SizedBox(height: 14),
                    itemBuilder: (_, i) => CarCard(
                      car: controller.filteredCars[i],
                      onViewDetails: () =>
                          controller.goToCarDetail(controller.filteredCars[i]),
                    ),
                  ),
                ),
                const SizedBox(height: 24),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
