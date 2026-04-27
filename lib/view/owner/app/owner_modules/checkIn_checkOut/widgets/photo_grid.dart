
import 'package:flutter/material.dart';
import 'package:ozie_solution_ui/app/color/app_colors.dart';

class PhotoGrid extends StatelessWidget {
  final List<String> labels;

  const PhotoGrid({super.key, required this.labels});

  @override
  Widget build(BuildContext context) {
    return GridView.builder(
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      itemCount: labels.length,
      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 2,
        crossAxisSpacing: 12,
        mainAxisSpacing: 12,
        childAspectRatio: 1.5,
      ),
      itemBuilder: (_, i) => PhotoSlot(label: labels[i]),
    );
  }
}

class PhotoSlot extends StatelessWidget {
  final String label;
  const PhotoSlot({super.key, required this.label});

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        border: Border.all(color: AppColors.divider),
        borderRadius: BorderRadius.circular(10),
      ),
      child: Center(child: Text(label)),
    );
  }
}
