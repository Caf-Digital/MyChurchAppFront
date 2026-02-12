import 'package:church_app/core/constants/assets.dart';
import 'package:church_app/core/constants/colors.dart';
import 'package:church_app/core/widgets/avatar/avatar_stack.dart';
import 'package:church_app/core/widgets/buttons/secondary_button.dart';
import 'package:church_app/core/widgets/text_item/semi_light_text.dart';
import 'package:church_app/core/widgets/text_item/semibold_title.dart';
import 'package:flutter/material.dart';
import 'package:gap/gap.dart';

class StudyVerseCard extends StatelessWidget {
  final String verset;
  final List<String> images;
  final VoidCallback? onToRead;
  final VoidCallback? onModify;
  const StudyVerseCard({
    super.key,
    required this.verset, 
    this.images = const ["assets/images/static_imgs/avatar/avatar_4.jpg","assets/images/static_imgs/avatar/avatar_6.jpg","assets/images/static_imgs/avatar/avatar_7.jpg","assets/images/static_imgs/avatar/avatar_1.jpg","assets/images/static_imgs/avatar/avatar_2.jpg"], 
    this.onToRead, 
    this.onModify
  });

  @override
  Widget build(BuildContext context) {
    // final theme = Theme.of(context).colorScheme;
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
          SemiboldTitle(title: "Verset", size: 16),
          const Gap(8),
          SemiLightText(text: verset, size: 14),
          const Gap(8),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              AvatarStack(images: images, size: 26,),
              const Gap(16),
               _buttons(),
            ],
          ),
        ],
      ),
    );
  }
  Row _buttons() {
    return Row(
      mainAxisAlignment: MainAxisAlignment.start,
      children: [
        SecondaryButton(text: "LIRE", size: 12, onPressed: onToRead, bgColor: Colors.transparent,),
        SecondaryButton(text: "MODIFIER", size: 12, onPressed: onModify, bgColor: Colors.transparent,),
      ],
    );
  }
}