import 'package:church_app/core/constants/assets.dart';
import 'package:church_app/core/constants/colors.dart';
import 'package:church_app/core/widgets/buttons/secondary_button.dart';
import 'package:church_app/core/widgets/buttons/secondary_icon_button.dart';
import 'package:church_app/core/widgets/text_item/semi_light_text.dart';
import 'package:church_app/core/widgets/text_item/semibold_title.dart';
import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:iconify_design/iconify_design.dart';

class ProgramCard extends StatelessWidget {
  final String title;
  final String? subject;
  final String verse;
  final String date;
  final bool? isOnline;
  final String place;
  final String time;
  final VoidCallback? onParticipate;
  final VoidCallback? onAddToCalendar;
  const ProgramCard({
    super.key, 
    required this.title, 
    this.subject,
    required this.verse, 
    required this.date, 
    this.onParticipate, 
    this.onAddToCalendar, 
    this.isOnline=true, 
    this.place="En ligne", 
    required this.time});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context).colorScheme;
    return Container(
      padding: EdgeInsets.symmetric(horizontal: 16,),
      decoration: BoxDecoration(
        borderRadius: ChurchAppAssets.radius,
        border: Border.all(color: AppColors.textFieldBorder, width: 0.5),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Gap(16),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              SemiboldTitle(title: title, size: 14),
              _dateBox(),
            ],
          ),

          const Gap(3),
          if(subject != null) 
            SemiLightText(text: subject!, size: 12),
            const Gap(3),

          SemiLightText(text: verse, size: 12),
          const Gap(16),

          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.start,
                    children: [
                      isOnline == true ? IconifyIcon(icon: "heroicons-solid:status-online", size: 12, color: theme.onPrimary,) : IconifyIcon(icon: "mdi:location", size: 12, color: theme.onPrimary,), 
                    SemiLightText(text: "$place ", size: 12),
                    ],
                  ),
                  timeBox(),
                ],
              ),
              _buttons(),
            ],
          )
        ],
      ),
    );
  }

  Row timeBox() {
    return Row(
                  mainAxisAlignment: MainAxisAlignment.start,
                  children: [
                    SemiLightText(text: "à ", size: 12),
                    SemiboldTitle(title: time, size: 12),
                  ],
                );
  }

  Row _buttons() {
    return Row(
      mainAxisAlignment: MainAxisAlignment.start,
      children: [
        SecondaryIconButton(icon: "hugeicons:calendar-add-01", iconSize: 24, buttonSize: 40, onPressed: onAddToCalendar,),
        const Gap(15),
        SecondaryButton(text: "PARTCIPER", size: 14, onPressed: onParticipate),
      ],
    );
  }

  Row _dateBox() {
    return Row(
    mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        SemiLightText(text: "Le ", size: 12),
        SemiboldTitle(title: date, size: 12),
      ],
    );
  }
}