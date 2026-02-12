import 'package:church_app/core/constants/colors.dart';
import 'package:flutter/material.dart';

class BibleSelectorApp<T> extends StatelessWidget {
  final String value;
  final List<T> items;
  final String Function(T) itemLabel;
  final ValueChanged<T> onChanged;
  final double? width;

  const BibleSelectorApp({
    super.key,
    required this.value,
    required this.items,
    required this.itemLabel,
    required this.onChanged,
    this.width,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: width,
      padding: const EdgeInsets.symmetric(horizontal: 16),
      decoration: BoxDecoration(
        color: AppColors.surfaceElevated, // Fond jaune clair
        borderRadius: BorderRadius.circular(26),
      ),
      child: DropdownButtonHideUnderline(
        child: DropdownButton<T>(
          value: items.firstWhere(
            (item) => itemLabel(item) == value,
            orElse: () => items.first,
          ),
          icon: const Icon(Icons.keyboard_arrow_down, color: Colors.black87),
          isExpanded: true,
          style: const TextStyle(
            fontSize: 16,
            fontWeight: FontWeight.w600,
            color: Colors.black,
          ),
          dropdownColor: AppColors.surfaceElevated,
          items: items.map((T item) {
            return DropdownMenuItem<T>(
              value: item,
              child: Text(
                itemLabel(item),
                style: const TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.w600,
                ),
              ),
            );
          }).toList(),
          onChanged: (T? newValue) {
            if (newValue != null) {
              onChanged(newValue);
            }
          },
        ),
      ),
    );
  }
}
