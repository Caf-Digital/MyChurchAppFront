import 'package:church_app/core/constants/colors.dart';
import 'package:church_app/core/widgets/text_item/semibold_title.dart';
import 'package:flutter/material.dart';

class ThirdButton extends StatelessWidget {
  final String text;
  final double size;
  final VoidCallback? onPressed;
  const ThirdButton({super.key, required this.text, this.onPressed, required this.size});

  @override
  Widget build(BuildContext context) {
    return OutlinedButton(
      onPressed: onPressed,
      style: OutlinedButton.styleFrom(
        backgroundColor: Colors.transparent,
        side: BorderSide(
          width: 0,
          style: BorderStyle.none,
        ),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(6),
        ),
      ),
      child: SemiboldTitle(title: text, size: size, color: AppColors.link2,),
    );
  }
}