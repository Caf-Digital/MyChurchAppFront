import 'package:church_app/features/home/community/cellule/cellule_card/study_verse_card.dart';
import 'package:flutter/material.dart';
import 'package:gap/gap.dart';

class StudyVerseScreen extends StatelessWidget {
  const StudyVerseScreen({super.key});

  @override
  Widget build(BuildContext context) {
    List studyVerseCard = [
      StudyVerseCard(verset: "Lorem ipsum dolor sit amet, consectetur adipiscing elit.", onModify: (){},onToRead: (){},),
      StudyVerseCard(verset: "Lorem ipsum dolor sit amet, consectetur adipiscing elit.", onModify: (){},onToRead: (){},),
      StudyVerseCard(verset: "Lorem ipsum dolor sit amet, consectetur adipiscing elit.", onModify: (){},onToRead: (){},),
      StudyVerseCard(verset: "Lorem ipsum dolor sit amet, consectetur adipiscing elit.", onModify: (){},onToRead: (){},),
    ];
    return Container(
      child: ListView.separated(
        itemCount: studyVerseCard.length,
        itemBuilder: (context,index) => studyVerseCard[index], 
        separatorBuilder: (context, index) => const Gap(16), 
      ),
    );
  }
}