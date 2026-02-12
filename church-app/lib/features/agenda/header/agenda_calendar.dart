import 'package:church_app/core/constants/colors.dart';
import 'package:church_app/core/utils/utils.dart';
import 'package:church_app/core/widgets/text_item/semibold_title.dart';
import 'package:church_app/core/widgets/text_item/text_link_icon.dart';
import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:intl/intl.dart';
import 'package:table_calendar/table_calendar.dart';

class AgendaCalendar extends StatelessWidget {
  final DateTime focusedDate;
  final DateTime selectedDay;
  final Function(DateTime selected, DateTime focused) onDaySelected;
  final Function(DateTime focused)? onPageChanged;

  const AgendaCalendar({
    super.key,
    required this.focusedDate,
    required this.selectedDay,
    required this.onDaySelected,
    this.onPageChanged,
  });

  @override
  Widget build(BuildContext context) {
    final monthName = Utils.getMonthName(focusedDate);

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // 🔹 HEADER
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            SemiboldTitle(title: monthName, size: 16),
            TextButton(
              onPressed: () {
                Navigator.pushNamed(context, '/full-agenda');
              },
              child: const TextLinkIcon(
                text: "Voir le calendrier",
                icon: 'solar:calendar-outline',
              ),
            ),
          ],
        ),

        const Gap(12),

        TableCalendar(
          locale: 'fr_FR',
          headerVisible: false,
          focusedDay: focusedDate,
          firstDay: DateTime.utc(2000),
          lastDay: DateTime.utc(2100),
          calendarFormat: CalendarFormat.week,
          startingDayOfWeek: StartingDayOfWeek.monday,
          availableGestures: AvailableGestures.horizontalSwipe,
          daysOfWeekVisible: false,

          selectedDayPredicate: (day) => isSameDay(day, selectedDay),
          onDaySelected: onDaySelected,
          onPageChanged: onPageChanged,

          rowHeight: 80,
          calendarStyle: const CalendarStyle(
            isTodayHighlighted: false,
          ),

          calendarBuilders: CalendarBuilders(
            defaultBuilder: (context, day, focusedDay) {
              return _buildDayCell(
                context,
                day,
                background: AppColors.calendarNormalDay,
              );
            },
            todayBuilder: (context, day, focusedDay) {
              return _buildDayCell(
                context,
                day,
                background: AppColors.calendarFocusedDay,
              );
            },
            selectedBuilder: (context, day, focusedDay) {
              return _buildDayCell(
                context,
                day,
                background: AppColors.calendarSelectedDay,
                isSelected: true,
              );
            },
          ),
        ),

        const Gap(11),
      ],
    );
  }

  Widget _buildDayCell(BuildContext context,DateTime day, {required Color background,bool isSelected = false,}) {
    final theme = Theme.of(context).colorScheme;
    final dayName = Utils.capitalize(DateFormat.E('fr_FR').format(day)).substring(0, 3);

    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 4.5), // ✅ 9px entre blocs
      child: SizedBox.expand(
        child: Container(
          decoration: BoxDecoration(
            color: background,
            borderRadius: BorderRadius.circular(6),
          ),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Text(
                '${day.day}',
                style: TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.w600,
                  color: theme.onSurface,
                ),
              ),
              const SizedBox(height: 4),
              Text(
                dayName,
                style: TextStyle(
                  fontSize: 14,
                  fontWeight: FontWeight.w600,
                  color: theme.onSurface,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
