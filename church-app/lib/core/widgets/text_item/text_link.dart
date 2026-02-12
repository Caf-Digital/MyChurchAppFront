import 'package:church_app/core/constants/colors.dart';
import 'package:flutter/material.dart';

class TextLink extends StatelessWidget {
  final GestureTapCallback? onTap;
  final String texte;
  final double size;
  final Color? color;
  const TextLink({
    super.key,
    this.onTap,
    required this.texte,
    this.size = 12,
    this.color = AppColors.link,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Text(
        texte,
        style: TextStyle(
          color: color,
          fontWeight: FontWeight.w500,
          decoration: TextDecoration.underline,
          decorationColor: color,
          decorationThickness: 1.50,
          height: 1.24,
          fontSize: size,
        ),
      ),
    );
  }
}