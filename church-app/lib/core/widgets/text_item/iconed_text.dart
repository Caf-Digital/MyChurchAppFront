import 'package:flutter/material.dart';
import 'package:iconify_design/iconify_design.dart';
import 'package:gap/gap.dart';

class IconedText extends StatelessWidget {
  final String text;
  final String icon;
  const IconedText({super.key, required this.text, required this.icon});

  @override
  Widget build(BuildContext context) {
    final ColorScheme theme = Theme.of(context).colorScheme;
    return Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        IconifyIcon(icon : icon, size: 12, color: theme.onPrimary,),
        const Gap(4),
        Text(text, 
        style: TextStyle(color: theme.onPrimary, fontSize: 12)),
      ],
    );
  }
}