import 'package:flutter/material.dart';
import 'package:table_calendar/table_calendar.dart';

class FullAgenda extends StatelessWidget {
  const FullAgenda({super.key});

  @override

  Widget build(BuildContext context) {
    final focusedDay = DateTime.now();
    final firstDay = DateTime.utc(2000);
    final lastDay = DateTime.utc(2100);
    return Scaffold(
      appBar: AppBar(
        title: Text('Full Agenda'),
        centerTitle: true,
      ),
      body: Container(
        alignment: Alignment.center,
        child: ListView(
          children: [
            TableCalendar(
              focusedDay: focusedDay, 
              firstDay: firstDay, 
              lastDay: lastDay,
              calendarFormat: CalendarFormat.month,
            ),
          ],
        ),
      ),
    );
  }
}