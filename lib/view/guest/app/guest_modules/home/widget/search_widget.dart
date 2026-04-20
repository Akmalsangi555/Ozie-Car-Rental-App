
import 'package:flutter/material.dart';

class SearchWidget extends StatelessWidget {
  final Function(String)? onSubmitted;
  final VoidCallback? onFilterTap;
  final TextEditingController? controller;

  const SearchWidget({
    super.key,
    this.onSubmitted,
    this.onFilterTap,
    this.controller,
  });

  @override
  Widget build(BuildContext context) {
    const double fieldHeight = 50;

    return Row(
      children: [
        Expanded(
          child: SizedBox(
            height: fieldHeight,
            child: Container(
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(20),
                boxShadow: const [
                  BoxShadow(
                    color: Colors.black12,
                    blurRadius: 8,
                  ),
                ],
              ),
              child: TextField(
                controller: controller,
                onSubmitted: onSubmitted,
                style: const TextStyle(fontSize: 14),
                decoration: InputDecoration(
                  prefixIcon: Padding(
                    padding: const EdgeInsets.all(6.0),
                    child: Container(
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(20),
                        border: Border.all(color: Colors.black12),
                      ),
                      child: const Icon(
                        Icons.search,
                        size: 20,
                        color: Colors.grey,
                      ),
                    ),
                  ),
                  hintText: 'Search Cars...',
                  hintStyle: const TextStyle(
                    color: Colors.grey,
                    fontSize: 14,
                  ),
                  border: InputBorder.none,
                  contentPadding: const EdgeInsets.symmetric(
                    horizontal: 10,
                    vertical: 13,
                  ),
                ),
              ),
            ),
          ),
        ),

        const SizedBox(width: 8),

        SizedBox(
          height: fieldHeight,
          width: fieldHeight,
          child: GestureDetector(
            onTap: onFilterTap,
            child: Container(
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(50),
              ),
              child: const Icon(
                Icons.tune,
                size: 18,
              ),
            ),
          ),
        ),
      ],
    );
  }
}
