import 'package:church_app/core/constants/colors.dart';
import 'package:flutter/material.dart';

class PrimaryButton extends StatelessWidget {

  final double height = 52;
  final double width = double.infinity;
  final String text;
  final VoidCallback? onPressed;
  final List<Color> colors = [
    AppColors.primary,
    AppColors.secondary,
  ];

  PrimaryButton({
    super.key,
    required this.text,  
    required this.onPressed,
  });


  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: height,
      width: width,
      child: Material(
        color: Colors.transparent,
        borderRadius: BorderRadius.all(Radius.circular(14)),
        child: InkWell(
          borderRadius: BorderRadius.all(Radius.circular(14)),
          onTap: onPressed,
          child: Ink(
            decoration: BoxDecoration(
              gradient: LinearGradient(
                colors: colors,
                begin: Alignment.bottomRight,
                end: Alignment.topLeft,
                ),
              borderRadius: BorderRadius.all(Radius.circular(14)),
            ),
            child: Center(
              child: Text(
                text,
                style: TextStyle(
                  color: AppColors.textLight,
                  fontWeight: FontWeight.w600,
                  fontSize: 18,
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}