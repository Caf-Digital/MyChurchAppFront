import 'package:flutter/material.dart';

/// Widget d'affichage d'un verset biblique
/// Supporte le surlignage en 4 couleurs et les interactions
class VerseTextWidget extends StatelessWidget {
  final int verseNumber;
  final String verseText;
  final bool isHighlighted;
  final String? highlightColor;
  final VoidCallback? onTap;
  final VoidCallback? onLongPress;

  const VerseTextWidget({
    super.key,
    required this.verseNumber,
    required this.verseText,
    this.isHighlighted = false,
    this.highlightColor,
    this.onTap,
    this.onLongPress,
  });

  /// Obtenir la couleur de surlignage
  Color _getHighlightColor() {
    if (!isHighlighted || highlightColor == null) {
      return Colors.transparent;
    }
    
    switch (highlightColor) {
      case 'yellow':
        return const Color(0xFFFFF9E6);
      case 'blue':
        return const Color(0xFFE3F2FD);
      case 'pink':
        return const Color(0xFFFCE4EC);
      case 'green':
        return const Color(0xFFE8F5E9);
      default:
        return Colors.transparent;
    }
  }

  @override
  Widget build(BuildContext context) {
    ColorScheme theme = Theme.of(context).colorScheme;
    return GestureDetector(
      onTap: onTap,
      onLongPress: onLongPress,
      child: Container(
        margin: const EdgeInsets.only(bottom: 12),
        padding: const EdgeInsets.all(8),
        decoration: BoxDecoration(
          color: _getHighlightColor(),
          borderRadius: BorderRadius.circular(4),
        ),
        child: RichText(
          text: TextSpan(
            style: TextStyle(
              fontSize: 16,
              height: 1.6,
              color: theme.onSurface,
            ),
            children: [
              // Numéro du verset en gras
              TextSpan(
                text: '$verseNumber ',
                style: const TextStyle(
                  fontWeight: FontWeight.bold,
                  fontSize: 14,
                ),
              ),
              // Texte du verset
              TextSpan(text: verseText),
            ],
          ),
        ),
      ),
    );
  }
}