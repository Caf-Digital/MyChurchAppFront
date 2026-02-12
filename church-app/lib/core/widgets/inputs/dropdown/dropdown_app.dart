import 'package:church_app/core/widgets/text_item/input_head_title.dart';
import 'package:flutter/material.dart';

class DropdownApp<T> extends StatelessWidget {
  final String? label;
  final T? value;
  final void Function(T?)? onChanged;
  final List<Map<String, dynamic>> options; // List<Map<String, dynamic>>

  const DropdownApp({
    super.key,
    this.label,
    this.value,
    required this.onChanged,
    required this.options,
  });
  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        if(label!=null)
          InputHeadTitle(title: label!),
          const SizedBox(height: 8),
        DropdownButtonFormField<T>(
          isExpanded: true,
          initialValue: options.isNotEmpty ? options.first['value'] : null,
          onChanged: onChanged,
          items: options.map((option) {
            return DropdownMenuItem<T>(
              value: option['value'] as T,
              child: Text(option['label'].toString()),
            );
          }).toList(),
          
          borderRadius: BorderRadius.circular(2),
          decoration: InputDecoration(
            border: OutlineInputBorder(
              borderRadius: BorderRadius.circular(14),
            ),
          ),
          validator: (v) {
            if (v == null) return "Champ obligatoire";
            return null;
          },
        ),
      ],
    );
  }
}
