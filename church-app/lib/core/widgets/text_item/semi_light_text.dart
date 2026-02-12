import 'package:flutter/material.dart';

class SemiLightText extends StatelessWidget {
  final String text;
  final double size;
  final Color? color;
  final bool underline;
  const SemiLightText({super.key, required this.text, required this.size, this.color,this.underline = false,});

  @override
  Widget build(BuildContext context) {
    final ColorScheme theme = Theme.of(context).colorScheme;
    final textColor = color ?? theme.onPrimary;

    if (!underline) {
      return Text(
        text,
        style: TextStyle(
          fontWeight: FontWeight.w400,
          fontSize: size,
          color: textColor,
        ),
      );
    }

    return IntrinsicWidth(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisSize: MainAxisSize.min,
        children: [
          Text(
            text,
            style: TextStyle(
              fontWeight: FontWeight.w400,
              fontSize: size,
              color: textColor,
            ),
          ),
          const SizedBox(height: 4),
          Container(
            height: 2,
            color: textColor,
          ),
        ],
      ),
    );
  }
}