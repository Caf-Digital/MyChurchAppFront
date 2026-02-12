import 'package:flutter/material.dart';

class IconTextOutlineButton extends StatelessWidget {
  final IconData icon;
  final String text;
  final VoidCallback onPressed;
  final double height = 52;
  final double width = double.infinity;

  const IconTextOutlineButton({
    super.key,
    required this.icon,
    required this.onPressed,
    required this.text,  
    });

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: height,
      width: width,
      child: OutlinedButton.icon(
        onPressed: onPressed,
        icon: Icon(
          icon,
          color: Theme.of(context).outlinedButtonTheme.style?.foregroundColor?.resolve({}) ?? Colors.white,
        ),
        label: Text(
          text,
          style: TextStyle(
            color: Theme.of(context).outlinedButtonTheme.style?.foregroundColor?.resolve({}) ?? Colors.white,
            fontWeight: FontWeight.w600,
          ),
        ),
        style: OutlinedButton.styleFrom(
          side : BorderSide(
            color: Theme.of(context).outlinedButtonTheme.style?.foregroundColor?.resolve({}) ?? Colors.white, 
            width: 2,
          ),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(14),
          ),
          foregroundColor: Theme.of(context).outlinedButtonTheme.style?.foregroundColor?.resolve({}) ?? Colors.white,
        ),
      ),
    );
  }
}