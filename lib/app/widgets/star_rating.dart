import 'package:flutter/material.dart';
import 'package:ozie_solution_ui/app/color/app_colors.dart';

class StarRating extends StatelessWidget {
  final double rating;
  final double size;
  const StarRating({super.key, required this.rating, this.size = 14});

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: List.generate(5, (i) {
        if (i < rating.floor()) {
          return Icon(Icons.star, size: size, color: AppColors.starColor);
        } else if (i < rating) {
          return Icon(Icons.star_half, size: size, color: AppColors.starColor);
        }
        return Icon(Icons.star_outline, size: size, color: AppColors.textLight);
      }),
    );
  }
}
