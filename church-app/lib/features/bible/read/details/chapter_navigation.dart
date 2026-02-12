import 'package:flutter/material.dart';

/// Navigation entre chapitres avec flèches gauche/droite
/// Affiche le nom du livre et le numéro de chapitre au centre
class ChapterNavigation extends StatelessWidget {
  final String bookName;
  final int chapter;
  final VoidCallback? onPrevious;
  final VoidCallback? onNext;

  const ChapterNavigation({
    super.key,
    required this.bookName,
    required this.chapter,
    this.onPrevious,
    this.onNext,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(vertical: 20),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          // Bouton précédent
          IconButton(
            onPressed: onPrevious,
            icon: const Icon(Icons.chevron_left, size: 32),
            padding: EdgeInsets.zero,
            splashRadius: 24,
          ),
          
          // Affichage du chapitre actuel
          Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Text(
                bookName,
                style: const TextStyle(
                  fontSize: 14,
                  color: Colors.grey,
                  fontWeight: FontWeight.w500,
                ),
              ),
              const SizedBox(height: 4),
              Text(
                chapter.toString(),
                style: const TextStyle(
                  fontSize: 32,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ],
          ),
          
          // Bouton suivant
          IconButton(
            onPressed: onNext,
            icon: const Icon(Icons.chevron_right, size: 32),
            padding: EdgeInsets.zero,
            splashRadius: 24,
          ),
        ],
      ),
    );
  }
}