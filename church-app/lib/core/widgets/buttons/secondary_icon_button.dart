import 'package:church_app/core/constants/assets.dart';
import 'package:church_app/core/constants/colors.dart';
import 'package:flutter/material.dart';
import 'package:iconify_design/iconify_design.dart';

class SecondaryIconButton extends StatelessWidget {
  final String icon;
  final double iconSize;
  final double buttonSize;
  final VoidCallback? onPressed;
  final Color? backgroundColor;
  final Color? iconColor;
  final EdgeInsets padding;

  const SecondaryIconButton({
    super.key,
    required this.icon,
    required this.iconSize,
    required this.buttonSize,
    this.onPressed,
    this.backgroundColor,
    this.iconColor,
    this.padding = EdgeInsets.zero,
  });

  @override
  Widget build(BuildContext context) {
    final bgColor = backgroundColor ?? AppColors.btnSecondary;
    final icColor = iconColor ?? AppColors.link2;

    return Material(
      color: bgColor, // 👈 IMPORTANT pour voir le splash
      borderRadius: ChurchAppAssets.radius,
      child: InkWell(
        onTap: onPressed,
        borderRadius: ChurchAppAssets.radius,
        splashColor: icColor.withValues(alpha: 0.2),
        highlightColor: icColor.withValues(alpha:0.1),
        child: SizedBox(
          width: buttonSize,
          height: buttonSize,
          child: Padding(
            padding: padding,
            child: Center(
              child: IconifyIcon(
                icon: icon,
                size: iconSize,
                color: icColor,
              ),
            ),
          ),
        ),
      ),
    );
  }
}
