/* import 'package:church_app/core/constants/colors.dart';
import 'package:church_app/core/utils/utils.dart';
import 'package:church_app/core/widgets/text_item/medium_text.dart';
import 'package:church_app/models/user_time_disponibility.dart';
import 'package:flutter/material.dart';

class RendezVousCard extends StatelessWidget {
  final UserTimeDisponibility disponibility;
  const RendezVousCard({super.key, required this.disponibility,});

  @override
  Widget build(BuildContext context) {
    return Card(
      elevation: 0,
      margin: EdgeInsets.zero,
      child: Container(
        padding: EdgeInsets.all(14),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(6),
          border: Border.all(color: AppColors.textFieldBorder.withValues(alpha: 0.4),width:1,),
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.start,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                MediumText(text: Utils.toDateMin(disponibility.day), size: 16),
                MediumText(text: disponibility.timeIntervalToShow(), size: 16),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
 */

import 'package:church_app/core/constants/colors.dart';
import 'package:church_app/core/utils/utils.dart';
import 'package:church_app/core/widgets/text_item/medium_text.dart';
import 'package:church_app/models/user_time_disponibility.dart';
import 'package:flutter/material.dart';

class RendezVousCard extends StatelessWidget {
  final UserTimeDisponibility disponibility;
  final bool isSelected;
  final VoidCallback? onTap;

  const RendezVousCard({
    super.key,
    required this.disponibility,
    this.isSelected = false,
    this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Card(
        elevation: 0,
        margin: EdgeInsets.zero,
        child: Container(
          padding: EdgeInsets.all(14),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(6),
            border: Border.all(
              color: isSelected
                  ? AppColors.primary // 🔥 bordure sélectionnée
                  : AppColors.textFieldBorder.withValues(alpha: 0.4),
              width: 1,
            ),
          ),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.start,
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  MediumText(text: Utils.toDateMin(disponibility.day), size: 16),
                  MediumText(text: disponibility.timeIntervalToShow(), size: 16),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
