import 'package:church_app/core/constants/colors.dart';
import 'package:church_app/core/utils/utils.dart';
import 'package:flutter/material.dart';
import 'package:syncfusion_flutter_calendar/calendar.dart';

class AgendaSfCalendar extends StatefulWidget {
  final DateTime? dateFocused;
  const AgendaSfCalendar({super.key, required this.dateFocused});
  @override
  State<AgendaSfCalendar> createState() => _AgendaSfCalendarState();
}

class _AgendaSfCalendarState extends State<AgendaSfCalendar> {
  late final CalendarController _controller;

  @override
  void initState() {
    super.initState();
    _controller = CalendarController();
    _controller.selectedDate = widget.dateFocused;
    _controller.displayDate = widget.dateFocused;
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return SfCalendar(
      controller: _controller,
      firstDayOfWeek: 1,
      view: CalendarView.week,
      initialSelectedDate: widget.dateFocused,
      initialDisplayDate: widget.dateFocused,
      // cellBorderColor: AppColors.textFieldBorder,
      timeSlotViewSettings: _timeStlotViews(),
      // 🔹 STYLE DES JOURS
      viewHeaderStyle: _viewHeaderStyle(),
      todayHighlightColor: AppColors.calendarFocusedDay,
      selectionDecoration: BoxDecoration(
        color: AppColors.calendarSelectedDay, // jaune
        borderRadius: BorderRadius.circular(6),
      ),

      // 🔹 CLIC SUR UN JOUR
      onTap: _onTap,
    );
  }

  void _onTap(CalendarTapDetails details) {
    if (details.date == null) return;

    debugPrint(Utils.toDateTime(details.date!));

    setState(() {
      _controller.selectedDate = details.date;
      _controller.displayDate = details.date;
    });
  }

  ViewHeaderStyle _viewHeaderStyle() {
    return const ViewHeaderStyle(
      dayTextStyle: TextStyle(fontSize: 11),
      dateTextStyle: TextStyle(
        fontSize: 16,
        fontWeight: FontWeight.w600,
      ),
    );
  }

  TimeSlotViewSettings _timeStlotViews() {
    return const TimeSlotViewSettings(
      startHour: 0,
      endHour: 0,
      timeIntervalHeight: 0,
    );
  }
  
}