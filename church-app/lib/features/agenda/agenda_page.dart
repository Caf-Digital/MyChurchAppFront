import 'package:church_app/core/widgets/navigations/app_topbar.dart';
import 'package:church_app/features/agenda/detail/activity_detail.dart';
import 'package:church_app/features/agenda/floating_button/agenda_floating_butons.dart';
import 'package:church_app/features/agenda/header/agenda_header.dart';
import 'package:church_app/models/agenda_event.dart';
import 'package:flutter/material.dart';

class AgendaPage extends StatefulWidget {
  const AgendaPage({super.key});

  @override
  State<AgendaPage> createState() => _AgendaPageState();
}

class _AgendaPageState extends State<AgendaPage> {
  DateTime _day = DateTime.now();
  DateTime _monthFocused = DateTime.now();
  /*  à prendre par l'API  */
  @override
  Widget build(BuildContext context) {
  final List<AgendaEvent> weekActivities = [];
  final List<AgendaEvent> dayActivities = [
    AgendaEvent(date: DateTime.now(),title: "Activité A", action: "CONFIRMER", description: "Juste une activité", location: "Salle 1", time: "9:30",),
    AgendaEvent(date: DateTime.now(),title: "Activité B", action: "PARTICIPER", description: "Juste une activité", location: "Salle 2", time: "14:30"),
    AgendaEvent(date: DateTime.now(),title: "Activité C", action: "CONFIRMER", description: "Description d'un activité A", location: "Salle 1", time: "15:00"),
    AgendaEvent(date: DateTime.now(),title: "Activité C", action: "CONFIRMER", description: "Description d'un activité A", location: "Salle 1", time: "15:00"),
    AgendaEvent(date: DateTime.now(),title: "Activité C", action: "CONFIRMER", description: "Description d'un activité A", location: "Salle 1", time: "15:00"),
    AgendaEvent(date: DateTime.now(),title: "Activité C", action: "CONFIRMER", description: "Description d'un activité A", location: "Salle 1", time: "15:00"),
  ];
    return Scaffold(
      appBar: AppTopbar(title: "Agenda"),
      body: Container(
        padding: const EdgeInsets.symmetric(horizontal: 30),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.start,
          children: [
            AgendaHeader(
              selectedDay: _day, 
              focusedDay: _monthFocused,
              onDaySelected: (selectedDay, focusedDay) => setState(() {_day = selectedDay;}),
              onPageChanged: (focusedDay) => setState(() {_monthFocused = focusedDay;}),
            ),
            Expanded(child: ActivityDetail(dayActivities: dayActivities, weekActivities: weekActivities, day: _day)),
          ]
        ),
      ),
      floatingActionButton: AgendaFloatingButons(),
    );
  }
}

