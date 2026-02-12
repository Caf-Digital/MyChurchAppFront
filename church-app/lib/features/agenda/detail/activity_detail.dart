// ignore_for_file: public_member_api_docs, sort_constructors_first
import 'package:church_app/core/utils/utils.dart';
import 'package:church_app/core/widgets/text_item/medium_text.dart';
import 'package:church_app/core/widgets/text_item/semibold_title.dart';
import 'package:church_app/features/agenda/detail/agenda_activity_card.dart';
import 'package:flutter/material.dart';

import 'package:church_app/models/agenda_event.dart';
import 'package:gap/gap.dart';

class ActivityDetail extends StatefulWidget {
  final DateTime day;
  final List<AgendaEvent> dayActivities;
  final List<AgendaEvent> weekActivities;
  const ActivityDetail({
    super.key,
    required this.dayActivities,
    required this.weekActivities, 
    required this.day,
  });

  @override
  State<ActivityDetail> createState() => _ActivityDetailState();
}

class _ActivityDetailState extends State<ActivityDetail> {
  @override
  Widget build(BuildContext context) {
    return ListView(
      padding: EdgeInsets.zero,
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            SemiboldTitle(title: "Activité du jour", size: 16),
            MediumText(text: Utils.toDate(widget.day), size: 14),
          ],
        ),
        Gap(16),
            /* Mettre ici un iterator  qui parcour a liste de weekActivities et mettre un espacement de 8 */
        ListView.builder(
          itemCount: widget.dayActivities.length,
          shrinkWrap: true,
          physics: const NeverScrollableScrollPhysics(),
          itemBuilder: (context, index) {
            final activity = widget.dayActivities[index];
            return Padding(
              padding: const EdgeInsets.only(bottom: 8),
              child: AgendaActivityCard(event: activity, onPressed: (){},),
            );
          },
        ),
      
        Gap(22),
        SemiboldTitle(title: "Activité de la semaine", size: 16),
        Gap(16),
            /* Mettre ici un iterator  qui parcour a liste dayActiviies et mettre un espacement de 9 */
            // 🔹 Activités de la semaine
        ListView.builder(
          itemCount: widget.weekActivities.length,
          shrinkWrap: true,
          physics: const NeverScrollableScrollPhysics(),
          itemBuilder: (context, index) {
            final activity = widget.weekActivities[index];
            return Padding(
              padding: const EdgeInsets.only(bottom: 9),
              child: AgendaActivityCard(event: activity),
            );
          },
        ),
      ],
    );
  }
}