import 'package:church_app/core/constants/assets.dart';
import 'package:church_app/core/widgets/buttons/secondary_button.dart';
import 'package:church_app/core/widgets/buttons/third_button.dart';
import 'package:church_app/core/widgets/text_item/medium_text.dart';
import 'package:flutter/material.dart';

class AnnouncementCard extends StatelessWidget {
  final String announcement;
  final VoidCallback onParticipate;
  final VoidCallback onRemind;

  const AnnouncementCard({
    super.key,
    required this.announcement,
    required this.onParticipate,
    required this.onRemind,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        borderRadius: ChurchAppAssets.radius,
        border: Border.all(color: Colors.grey.shade300),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          /// 🔹 TEXT prend tout l’espace dispo
          Expanded(
            child: MediumText(text: announcement,size: 16,
            ),
          ),

          const SizedBox(height: 14),

          /// 🔹 Boutons toujours en bas
          Row(
            children: [
              SecondaryButton(text: "PARTICIPER",size: 14,onPressed: onParticipate,),
              const SizedBox(width: 19),
              ThirdButton(text: "REMIND ME",size: 14,onPressed: onRemind,),
            ],
          ),
        ],
      ),
    );
  }
}
