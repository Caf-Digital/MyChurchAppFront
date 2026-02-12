import 'package:flutter/material.dart';

class StepIndicator extends StatelessWidget {
  final int currentStep;
  final int totalSteps;

  const StepIndicator({
    super.key,
    required this.currentStep,
    required this.totalSteps,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: List.generate(totalSteps, (index) {
        final isActive = index == currentStep;

        return AnimatedContainer(
          duration: const Duration(milliseconds: 300),
          margin: const EdgeInsets.symmetric(horizontal: 6),
          height: 5,
          width: isActive ? 48 : 46,
          decoration: BoxDecoration(
            color: isActive
                ? Color.fromRGBO(179, 179, 179, 1)
                : Color.fromRGBO(218, 218, 218, 1),
            borderRadius: BorderRadius.circular(12),
          ),
        );
      }),
    );
  }
}
