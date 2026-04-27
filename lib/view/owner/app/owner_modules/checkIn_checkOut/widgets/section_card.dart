
import 'package:flutter/material.dart';
import 'package:ozie_solution_ui/app/theme/app_text_styles.dart';

class SectionCard extends StatelessWidget {
  final String title;
  final String subtitle;
  final Widget child;

  const SectionCard({
    super.key,
    required this.title,
    required this.subtitle,
    required this.child,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(title, style: AppTextStyles.subtitle),
          Text(subtitle, style: AppTextStyles.bodySmall),
          const SizedBox(height: 12),
          child,
        ],
      ),
    );
  }
}
