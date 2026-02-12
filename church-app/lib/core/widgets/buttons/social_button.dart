import 'package:flutter/material.dart';

class SocialButton extends StatelessWidget {
  final String imagePath;
  final VoidCallback? onTap;

  const SocialButton({
    super.key,
    required this.imagePath,
    this.onTap,
  });

  @override
  Widget build(BuildContext context) {

    final scheme = Theme.of(context);
    return Container(
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        boxShadow: [
          BoxShadow(
            color: scheme.shadowColor,
            blurRadius: 6,
            offset: Offset(0, 4),
          ),
        ],
      ),
      child: Material(
        color: Colors.transparent,
        shape: const CircleBorder(),
        clipBehavior: Clip.antiAlias, // 🔥 IMPORTANT
        child: InkWell(
          onTap: onTap,
          customBorder: const CircleBorder(),
          enableFeedback: true,
          splashColor: scheme.colorScheme.onSurface.withValues(alpha: 0.1),
          child: SizedBox(
            height: 46,
            width: 46,
            child: Ink.image(
              image: AssetImage(imagePath),
              fit: BoxFit.contain,
            ),
          ),
        ),
      ),
    );
  }
}
