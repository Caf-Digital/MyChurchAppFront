import 'package:church_app/features/home/community/cellule/cellule_card/program_card.dart';
import 'package:flutter/material.dart';
import 'package:gap/gap.dart';

class ProgramScreen extends StatelessWidget {
  const ProgramScreen({super.key});

  @override
  Widget build(BuildContext context) {
    List programCard = [
      ProgramCard(title: "Réunion de Prière", subject: "Sujet de prière", verse: "Gen 1: 1-5", date: "16/12/2025", time: "9h45", onParticipate: (){}, onAddToCalendar: (){},),
      ProgramCard(title: "Etude biblique", verse: "Gen 1: 1-5", date: "18/12/2025", time: "10h00", isOnline: false, place: "Salle 1",onAddToCalendar: (){},onParticipate: (){}),
      ProgramCard(title: "Réunion de Prière", subject: "Sujet de prière", verse: "Gen 1: 1-5", date: "16/12/2025", time: "9h45", onParticipate: (){}, onAddToCalendar: (){},),
      ProgramCard(title: "Etude biblique", verse: "Gen 1: 1-5", date: "18/12/2025", time: "10h00", isOnline: false, place: "Salle 1",onAddToCalendar: (){},onParticipate: (){}),
    ];
    return Container(
      child: ListView.separated(
        itemCount: programCard.length,
        itemBuilder: (context, index) => programCard[index],
        separatorBuilder: (context, index) => const Gap(16),
      ),
    );
  }
}