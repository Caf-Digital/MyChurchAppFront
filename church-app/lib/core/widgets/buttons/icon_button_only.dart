import 'package:flutter/material.dart';
import 'package:iconify_design/iconify_design.dart';

class IconButtonOnly extends StatelessWidget {
  final String icon;
  final VoidCallback onTap;
  final bool isFilled;
  final Color? color;
  final double? size;

  const IconButtonOnly.filled({
    super.key,
    required this.icon,
    required this.onTap,
    this.isFilled = true,
    this.color, this.size,
  });

  const IconButtonOnly({
    super.key,
    required this.icon,
    required this.onTap,
    this.isFilled = false,
    this.color, this.size,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context).colorScheme;

    return InkWell(
      borderRadius: BorderRadius.circular(12),
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.all(10),
        child: IconifyIcon(
          icon: icon,
          size: size?? 22,
          color: color ?? theme.onSurface,
        ),
      ),
    );
  }
}
