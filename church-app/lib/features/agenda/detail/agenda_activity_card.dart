import 'package:church_app/core/constants/colors.dart';
import 'package:church_app/core/widgets/buttons/secondary_button.dart';
import 'package:church_app/core/widgets/text_item/iconed_text.dart';
import 'package:church_app/core/widgets/text_item/semi_light_text.dart';
import 'package:church_app/core/widgets/text_item/semibold_title.dart';
import 'package:church_app/models/agenda_event.dart';
import 'package:flutter/material.dart';
import 'package:gap/gap.dart';

class AgendaActivityCard extends StatelessWidget {
  final AgendaEvent event;
  final VoidCallback? onPressed;

  const AgendaActivityCard({
    super.key,
    required this.event,
    this.onPressed,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      elevation: 0,
      margin: EdgeInsets.zero,
      child: Container(
        padding: const EdgeInsets.all(14),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(6),
          border: Border.all(color: AppColors.textFieldBorder.withValues(alpha: 0.4),width:1,),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                SemiboldTitle(title: event.title, size: 12),
                if (event.time != null) Row( mainAxisAlignment: MainAxisAlignment.end ,children: [SemiLightText(text: 'à ', size: 12),SemiboldTitle(title : event.time!,size :12)],),
              ],
            ),
            const Gap(7),
            SemiLightText(text : event.description, size: 12,),
            const Gap(16),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                IconedText(text: event.location, icon: "akar-icons:location"),
                SecondaryButton(text: event.action, size: 14, onPressed: onPressed,)
              ],
            )
          ],
        ),
      ),
    );
  }
}
