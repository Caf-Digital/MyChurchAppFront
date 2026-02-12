import 'package:church_app/core/constants/colors.dart';
import 'package:flutter/material.dart';

class ChoiceItemCard extends StatelessWidget {
  final String label;
  final String image;
  final bool isSelected;
  final VoidCallback onTap;

  const ChoiceItemCard({
    super.key,
    required this.label,
    required this.image,
    required this.isSelected,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return GestureDetector(
      onTap: onTap,
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 200),
        height: 70,
        padding: const EdgeInsets.only(left: 22),
        decoration: BoxDecoration(
          color: isSelected
              ? theme.inputDecorationTheme.focusedBorder?.borderSide.color
              : AppColors.purpleCardChoiceBackGround,
          borderRadius: BorderRadius.circular(6),
           border: Border.all(
          color: isSelected
              ? theme.inputDecorationTheme.focusedBorder?.borderSide.color ?? Colors.blue
              : theme.inputDecorationTheme.enabledBorder?.borderSide.color ?? Colors.grey,
          width: theme.inputDecorationTheme.enabledBorder?.borderSide.width ?? 1,
        ),
        ),
        child: Stack(
          children: [
            /// 🏷️ Label (bas gauche)
            Positioned(
              top: 38,
              left: 0,
              child: Text(
                label,
                style: TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.w400,
                  color: theme.inputDecorationTheme.labelStyle?.color,
                ),
              ),
            ),

            /// 🖼️ Image (droite)
            Positioned(
              right: 12,
              top: (70 - 57.41) / 2,
              child: SizedBox(
                width: 59.74,
                height: 57.41,
                child: Container(
                  decoration: BoxDecoration(
                    boxShadow: [
                      BoxShadow(color: theme.shadowColor.withValues(alpha: 0.4), blurRadius: 6, offset: const Offset(-2, 5)),
                    ],
                  ),
                  child: Image.asset( image, ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
