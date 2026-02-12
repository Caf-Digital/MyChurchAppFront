import 'package:church_app/core/constants/assets.dart';
import 'package:flutter/material.dart';

class OutlineButtonCustom extends StatelessWidget 
{
  final String text;
  final VoidCallback onPressed;
  final double height = 52;
  final double width = double.infinity;
  const OutlineButtonCustom({super.key, required this.text, required this.onPressed});

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: height,
      width: width,
      child: OutlinedButton(
        onPressed: onPressed,
        style: OutlinedButton.styleFrom(
          side : BorderSide(
            color: Theme.of(context).outlinedButtonTheme.style?.foregroundColor?.resolve({}) ?? Colors.white,
            width: 2,
          ),
          shape: RoundedRectangleBorder(
            borderRadius: ChurchAppAssets.radius,
          ),
          foregroundColor: Theme.of(context).outlinedButtonTheme.style?.foregroundColor?.resolve({}) ?? Colors.white,
        ),
        child: Text(
          text,
          style: TextStyle(
            color: Theme.of(context).outlinedButtonTheme.style?.foregroundColor?.resolve({}) ?? Colors.white,
            fontWeight: FontWeight.w600,
          ),
        ),
        
      ),
    );
  }
}