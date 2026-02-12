import 'package:flutter/material.dart';

class SemiboldTitle extends StatelessWidget {
  final String title;
  final double size;
  final Color? color;
  final TextAlign? textAlign;
  final TextStyle? style;
  const SemiboldTitle({super.key, required this.title, required this.size, this.color, this.textAlign, this.style});

  @override
  Widget build(BuildContext context) {
    final ColorScheme theme = Theme.of(context).colorScheme;
    return Text(
      title, 
      style: style??TextStyle(
        fontWeight: FontWeight.w600,
        fontSize: size,
        color: color??theme.onPrimary
      ),
      textAlign: textAlign,
    );
  }
}