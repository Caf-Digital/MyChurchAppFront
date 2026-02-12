import 'package:flutter/material.dart';

class ChatCategoryMenu extends StatefulWidget {
  const ChatCategoryMenu({super.key});

  @override
  State<ChatCategoryMenu> createState() => _ChatCategoryMenuState();
}

class _ChatCategoryMenuState extends State<ChatCategoryMenu> {
  int selectedIndex = 0;

  final List<String> categories = [
    "Tous",
    "Non lus",
    "Favoris",
    "Groupes",
    "Groupes 1",
    "Groupes 2",
    "Groupes 3",
  ];

  @override
  Widget build(BuildContext context) {
    final ColorScheme theme = Theme.of(context).colorScheme;

    return SizedBox(
      height: 45,
      child: SingleChildScrollView(
        scrollDirection: Axis.horizontal,
        padding: const EdgeInsets.symmetric(horizontal: 16),
        child: Row(
          children: List.generate(categories.length, (index) {
            final isSelected = selectedIndex == index;
            return _buildCategoryItem(isSelected, index, theme);
          }),
        ),
      ),
    );
  }

  Widget _buildCategoryItem(bool isSelected, int index, ColorScheme theme) {
    return GestureDetector(
      onTap: () => setState(() => selectedIndex = index),
      child: Padding(
        padding: const EdgeInsets.only(right: 10), // espace entre menus
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 250),
          padding: const EdgeInsets.symmetric(horizontal: 16),
          decoration: BoxDecoration(
            color: isSelected ? theme.secondary : Colors.grey.shade200,
            borderRadius: BorderRadius.circular(20),
          ),
          alignment: Alignment.center,
          child: Text(
            categories[index],
            style: TextStyle(
              color: isSelected ? Colors.white : Colors.black87,
              fontWeight: isSelected ? FontWeight.w600 : FontWeight.normal,
            ),
          ),
        ),
      ),
    );
  }
}
