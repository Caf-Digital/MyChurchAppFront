import 'package:church_app/core/constants/colors.dart';
import 'package:church_app/core/widgets/text_item/text_link.dart';
import 'package:flutter/material.dart';
import 'package:iconify_design/iconify_design.dart';

class TextLinkIcon extends StatelessWidget {
  final String icon;
  final String text;
  final Color? color;
  final double iconSize;
  final double fontSize;
  const TextLinkIcon({super.key, required this.icon, required this.text, this.color = AppColors.link2, this.iconSize=24, this.fontSize=14});

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.start,
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        TextLink(texte: text,color: color,size: fontSize),
        const SizedBox(width: 8,),
        IconifyIcon(icon: icon, color: color,size: iconSize,),
      ],
    );
  }
}