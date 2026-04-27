
import 'package:flutter/material.dart';
import 'package:ozie_solution_ui/app/widgets/car_card.dart';

class PopularCarsWidget extends StatelessWidget {
  final List<dynamic> cars;
  final Function(dynamic) onViewDetails;

  const PopularCarsWidget({
    super.key,
    required this.cars,
    required this.onViewDetails,
  });

  @override
  Widget build(BuildContext context) {
    return ListView.separated(
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      padding: const EdgeInsets.symmetric(horizontal: 20),
      itemCount: cars.length,
      separatorBuilder: (_, __) => const SizedBox(height: 14),
      itemBuilder: (_, i) => CarCard(
        car: cars[i],
        onViewDetails: () => onViewDetails(cars[i]),
      ),
    );
  }
}
