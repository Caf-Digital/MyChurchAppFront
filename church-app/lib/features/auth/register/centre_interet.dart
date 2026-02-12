import 'package:church_app/core/widgets/choice/choice_item_card.dart';
import 'package:church_app/core/widgets/text_item/head_title.dart';
import 'package:flutter/material.dart';

class CentreInteret extends StatelessWidget {
  final List<Map<String, dynamic>> interets;
  final List<String> selected;
  final ValueChanged<List<String>> onChanged;

  const CentreInteret({
    super.key,
    required this.interets,
    required this.selected,
    required this.onChanged,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.only(left: 30, top: 20, right: 30),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          HeadTitle(title: "Qu'aimerez-vous suivre ?"),
          const SizedBox(height: 16),
          ChoiceItemCard(label: "Louange", isSelected: false, image: "assets/images/card_data/louange_icon.png", onTap: (){},),
          const SizedBox(height: 16),
          ChoiceItemCard(label: "Etude Biblique", isSelected: false, image: "assets/images/card_data/louange_icon.png", onTap: (){},),
          const SizedBox(height: 16),
          ChoiceItemCard(label: "Etude Biblique", isSelected: false, image: "assets/images/card_data/louange_icon.png", onTap: (){},),
          const SizedBox(height: 16),
          ChoiceItemCard(label: "Etude Biblique", isSelected: false, image: "assets/images/card_data/louange_icon.png", onTap: (){},),
          const SizedBox(height: 16),
          Wrap(
            spacing: 12,
            runSpacing: 12,
            children: interets.map((e) {
              final isSelected = selected.contains(e['value']);
              return ChoiceChip(
                label: Text(e['label']),
                selected: isSelected,
                onSelected: (v) {
                  final newList = [...selected];
                  v ? newList.add(e['value']) : newList.remove(e['value']);
                  onChanged(newList);
                },
              );
            }).toList(),
          ),
        ],
      ),
    );
  }
}
