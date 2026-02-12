import 'package:church_app/core/constants/colors.dart';
import 'package:flutter/material.dart';

class PrimaryIconButton extends StatelessWidget {
  final VoidCallback onPressed;
  final Icon icon;
  const PrimaryIconButton({
    super.key,
    required this.onPressed,
    required this.icon,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.only(bottom: 10,top: 10),
      child : SizedBox(
        width: double.infinity,
        height: 50,
        child: IconButton(
          onPressed: onPressed, 
          icon: icon,
          style: IconButton.styleFrom(
            backgroundColor: Theme.of(context).colorScheme.primary,
            foregroundColor: AppColors.textLight,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(14),
            ),
          ),
        ),
      ),
    );
  }
}