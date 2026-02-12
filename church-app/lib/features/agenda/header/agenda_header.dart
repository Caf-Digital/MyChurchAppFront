import 'package:church_app/features/agenda/header/agenda_calendar.dart';
import 'package:flutter/material.dart';

class AgendaHeader extends StatelessWidget {

  final Function(DateTime selected, DateTime focused) onDaySelected;
  final Function(DateTime focused)? onPageChanged;
  final DateTime focusedDay;
  final DateTime selectedDay;
  const AgendaHeader({super.key, required this.onDaySelected, this.onPageChanged, required this.focusedDay, required this.selectedDay});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        AgendaCalendar(
          focusedDate: focusedDay,
          selectedDay: selectedDay,
          onDaySelected: onDaySelected,
          onPageChanged: onPageChanged,
        ),
      ],
    );
  }
  
}