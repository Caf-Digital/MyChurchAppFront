import 'package:church_app/core/constants/colors.dart';
import 'package:flutter/material.dart';

/// Barre d'actions pour les versets
/// Affiche les couleurs de surlignage et les boutons Save, Note, Copy
class VerseActionsBar extends StatelessWidget {
  final VoidCallback onSave;
  final VoidCallback onNote;
  final VoidCallback onCopy;
  final List<Color> highlightColors;
  final ValueChanged<String>? onHighlight;

  const VerseActionsBar({
    super.key,
    required this.onSave,
    required this.onNote,
    required this.onCopy,
    this.highlightColors = const [
      Color(0xFFFFC200), // Jaune
      Color(0xFF64B5F6), // Bleu
      Color(0xFFF06292), // Rose
      Color(0xFF81C784), // Vert
    ],
    this.onHighlight,
  });

  String _getColorName(Color color) {
    if (color.value == const Color(0xFFFFC200).value) return 'yellow';
    if (color.value == const Color(0xFF64B5F6).value) return 'blue';
    if (color.value == const Color(0xFFF06292).value) return 'pink';
    if (color.value == const Color(0xFF81C784).value) return 'green';
    return 'yellow';
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(vertical: 16, horizontal: 24),
      decoration: BoxDecoration(
        color: Colors.white,
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.05),
            blurRadius: 10,
            offset: const Offset(0, -2),
          ),
        ],
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
        children: [
          // Couleurs de surlignage
          ...highlightColors.map((color) => _buildColorButton(color)),
          
          const SizedBox(width: 24),
          
          // Bouton Save
          _buildActionButton(
            icon: Icons.bookmark_border,
            label: 'Save',
            onTap: onSave,
          ),
          
          // Bouton Note
          _buildActionButton(
            icon: Icons.edit_note,
            label: 'Note',
            onTap: onNote,
          ),
          
          // Bouton Copy
          _buildActionButton(
            icon: Icons.copy,
            label: 'Copy',
            onTap: onCopy,
          ),
        ],
      ),
    );
  }

  Widget _buildColorButton(Color color) {
    return GestureDetector(
      onTap: () => onHighlight?.call(_getColorName(color)),
      child: Container(
        width: 36,
        height: 36,
        decoration: BoxDecoration(
          color: color,
          shape: BoxShape.circle,
          border: Border.all(
            color: Colors.grey.withOpacity(0.3),
            width: 1,
          ),
        ),
      ),
    );
  }

  Widget _buildActionButton({
    required IconData icon,
    required String label,
    required VoidCallback onTap,
  }) {
    return GestureDetector(
      onTap: onTap,
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(icon, size: 24, color: AppColors.primary),
          const SizedBox(height: 4),
          Text(
            label,
            style: const TextStyle(
              fontSize: 12,
              fontWeight: FontWeight.w500,
              color: AppColors.primary,
            ),
          ),
        ],
      ),
    );
  }
}