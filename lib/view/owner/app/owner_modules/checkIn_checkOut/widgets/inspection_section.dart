
import 'package:flutter/material.dart';
import 'package:ozie_solution_ui/app/theme/app_text_styles.dart';

import 'info_box.dart';
import 'photo_grid.dart';
import 'section_card.dart';

class InspectionSection extends StatelessWidget {
  final String title;
  final String subtitle;
  final String fuel;
  final String odometer;
  final String notes;

  const InspectionSection({
    super.key,
    required this.title,
    required this.subtitle,
    required this.fuel,
    required this.odometer,
    required this.notes,
  });

  @override
  Widget build(BuildContext context) {
    return SectionCard(
      title: title,
      subtitle: subtitle,
      child: Column(
        children: [
          Row(
            children: [
              Expanded(child: InfoBox(label: 'Fuel Level', value: fuel)),
              const SizedBox(width: 12),
              Expanded(child: InfoBox(label: 'Odometer', value: odometer)),
            ],
          ),
          const SizedBox(height: 16),

          /// Photos
          const PhotoGrid(labels: [
            'Front View',
            'Back View',
            'Front Interior',
            'Back Interior',
          ]),

          const SizedBox(height: 16),

          /// Notes
          Align(
            alignment: Alignment.centerLeft,
            child: Text('Guest Notes', style: AppTextStyles.bodyMedium),
          ),
          const SizedBox(height: 8),
          Text(notes),
        ],
      ),
    );
  }
}
