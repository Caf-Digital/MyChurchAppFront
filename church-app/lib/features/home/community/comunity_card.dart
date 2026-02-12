import 'package:church_app/core/constants/assets.dart';
import 'package:church_app/core/constants/colors.dart';
import 'package:church_app/core/widgets/avatar/avatar_stack.dart';
import 'package:church_app/core/widgets/buttons/secondary_button.dart';
import 'package:church_app/core/widgets/text_item/semi_light_text.dart';
import 'package:church_app/core/widgets/text_item/semibold_title.dart';
import 'package:flutter/material.dart';
import 'package:gap/gap.dart';

class ComunityCard extends StatelessWidget {
  final String title;
  final String temps;
  final int? category; //0 = ma cellule, 1 = mes services, 2 = messages
  final VoidCallback? onPressed;
  
  const ComunityCard({super.key, required this.title, required this.temps, this.onPressed, this.category = 0});

  @override
  Widget build(BuildContext context) {
    final List<String> images = ["assets/images/static_imgs/avatar/avatar_4.jpg","assets/images/static_imgs/avatar/avatar_6.jpg","assets/images/static_imgs/avatar/avatar_7.jpg","assets/images/static_imgs/avatar/avatar_1.jpg","assets/images/static_imgs/avatar/avatar_2.jpg"];
    return Container(
      padding: EdgeInsets.symmetric(horizontal: 16,),
      // height: 110,
      decoration: BoxDecoration(
        borderRadius: ChurchAppAssets.radius,
        border: Border.all(color: AppColors.textFieldBorder, width: 0.5),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Gap(16),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              SemiboldTitle(title: title, size: 16),
              Row(
                mainAxisAlignment: MainAxisAlignment.end,
                children: [
                  SemiLightText(text: temps, size: 16),
                  Gap(8),
                  Container(
                    width: 8,
                    height: 8,
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      color: AppColors.errorText,
                    ),
                  ),
                ],)
            ],
          ),
          Gap(8),
          SemiLightText(text: "Responsable", size: 16),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              /* mettre ici la iste des respponsable */
              // SemiboldTitle(title: title, size: 16),
              AvatarStack(images: images),
              SecondaryButton(text: "VOIR", size: 16, onPressed: onPressed,),
            ],
          ),
        ],
      ),
    );
  }
}