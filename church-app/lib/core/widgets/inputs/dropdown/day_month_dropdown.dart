import 'package:church_app/core/utils/date_creation_app.dart';
import 'package:church_app/core/widgets/inputs/dropdown/dropdown_app.dart';
import 'package:church_app/core/widgets/inputs/dropdown/dropdown_app_list.dart';
import 'package:church_app/core/widgets/text_item/input_head_title.dart';
import 'package:flutter/material.dart';

class DayMonthDropdown extends StatefulWidget {
  final String label;
  final List<Map<String, dynamic>>? options;
  const DayMonthDropdown({
    super.key, 
    required this.label, 
    this.options = const [{"label": "15 min", "value": "15"}, {"label": "30 min", "value": "30"},]
    });

  @override
  State<DayMonthDropdown> createState() => _DayMonthDropdownState();
}
class _DayMonthDropdownState extends State<DayMonthDropdown> {

  int? monthSelected = 1;
  int? daySelected = 1;

  @override
  Widget build(BuildContext context) {

    final months = _initMonths();
    final daysOnMonth = _initDays(monthSelected ?? 1);

    // 🔥 Sécurité anti-crash
    if (!daysOnMonth.any((e) => e["value"] == daySelected)) {
      daySelected = 1;
    }

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        InputHeadTitle(title: widget.label),

        Row(
          children: [

            Expanded(
              child: DropdownAppList<int>(
                value: monthSelected,
                options: months,
                onChanged: (month) {
                  setState(() {
                    monthSelected = month;
                    daySelected = 1; // reset propre
                  });
                },
              ),
            ),

            const SizedBox(width: 12),

            Expanded(
              child: DropdownAppList<int>(
                value: daySelected,
                options: daysOnMonth,
                onChanged: (day) {
                  setState(() {
                    daySelected = day;
                  });
                },
              ),
            ),

            const SizedBox(width: 12),

            Expanded(
              child: DropdownApp<String>(
                options: widget.options!,
                onChanged: (v) {},
              ),
            ),
          ],
        )
      ],
    );
  }

  List<Map<String, dynamic>> _initMonths() {
    final months = DateCreationApp.months;

    return List.generate(
      months.length,
      (index) => {
        "label": months[index],
        "value": index + 1,
      },
    );
  }

  List<Map<String, dynamic>> _initDays(int month) {
    final days = DateCreationApp.generateDays(
      month,
      DateTime.now().year,
    );

    return days.map((day) => {
      "label": day.toString(),
      "value": day,
    }).toList();
  }
}
