import 'package:flutter/material.dart';

class MediumText extends StatelessWidget {
  final String text;
  final double size;
  final Color? color;

  const MediumText({
    super.key,
    required this.text,
    required this.size,
    this.color,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Text(
      text,
      style: theme.textTheme.bodyMedium?.copyWith(
        fontSize: size,
        fontWeight: FontWeight.w500,
        height: 1.4,
        color: color ?? theme.colorScheme.onSurface,
      ),
    );
  }
}
