import 'package:church_app/core/constants/colors.dart';
import 'package:church_app/core/widgets/buttons/icon_button_only.dart';
import 'package:church_app/core/widgets/text_item/medium_text.dart';
import 'package:flutter/material.dart';

class VerseCard extends StatelessWidget {
  final String verse;
  final String reference;

  const VerseCard({
    super.key,
    required this.verse,
    required this.reference,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: AppColors.surfacePrimary,
        borderRadius: BorderRadius.circular(16),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              const MediumText(text:  "Verset du jour", size: 16, color: AppColors.textLight,),
              MediumText(text:  reference, size: 16, color: AppColors.textLight,),
              //Text(reference, style: const TextStyle(fontWeight: FontWeight.w600)),
            ],
          ),
          const SizedBox(height: 15),
          MediumText(text:  verse, size: 16, color: AppColors.textLight,),
          // Text(verse,style: const TextStyle(fontSize: 18, height: 1.5),),
          const SizedBox(height: 20),
          Row(
            children: [
              IconButtonOnly(icon: "mdi:heart-outline", onTap: () {}, color: AppColors.textLight,),
              const SizedBox(width: 12),
              IconButtonOnly(icon: "ic:outline-share", onTap: () {}, color: AppColors.textLight,),
              const Spacer(),
              IconButtonOnly(icon: "mdi:bookmark-outline", onTap: () {}, color: AppColors.textLight,),
            ],
          ),
        ],
      ),
    );
  }
}
