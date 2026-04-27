
import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../checkIn_checkOut_controller.dart';
import 'section_card.dart';

class TripReviewSection extends StatelessWidget {
  final CheckinCheckoutController controller;

  const TripReviewSection({super.key, required this.controller});

  @override
  Widget build(BuildContext context) {
    return SectionCard(
      title: 'Trip Review',
      subtitle: 'Rate your guest',
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Obx(() => Row(
            children: List.generate(5, (i) {
              return IconButton(
                onPressed: () => controller.setGuestRating(i + 1.0),
                icon: Icon(
                  i < controller.guestRating.value
                      ? Icons.star
                      : Icons.star_border,
                ),
              );
            }),
          )),
          TextField(
            onChanged: (v) => controller.reviewText.value = v,
            decoration: const InputDecoration(hintText: 'Write review'),
          ),
        ],
      ),
    );
  }
}
