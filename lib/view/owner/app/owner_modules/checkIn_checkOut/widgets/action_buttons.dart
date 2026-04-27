
import 'package:flutter/material.dart';

class ActionButtons extends StatelessWidget {
  final VoidCallback onSubmit;
  final VoidCallback onSkip;

  const ActionButtons({
    super.key,
    required this.onSubmit,
    required this.onSkip,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        ElevatedButton(
          onPressed: onSubmit,
          child: const Text('Submit'),
        ),
        TextButton(
          onPressed: onSkip,
          child: const Text('Skip'),
        ),
      ],
    );
  }
}
