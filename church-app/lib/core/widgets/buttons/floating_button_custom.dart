import 'package:church_app/core/constants/colors.dart';
import 'package:flutter/material.dart';
import 'package:iconify_design/iconify_design.dart';

class FloatingButtonCustom extends StatelessWidget 
{
  final IconifyIcon icon;
  final VoidCallback onPressed;
  const FloatingButtonCustom({super.key, required this.icon, required this.onPressed});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(8.0),
      child: FloatingActionButton(
        heroTag: null,
        onPressed: onPressed,
        //Make the background color gradient
        backgroundColor: AppColors.primary,
        foregroundColor: AppColors.textLight,
        child: icon,
      ),
    );
  }
}