import 'package:church_app/core/widgets/text_item/input_head_title.dart';
import 'package:datepicker_dropdown/datepicker_dropdown.dart';
import 'package:datepicker_dropdown/order_format.dart';
import 'package:flutter/material.dart';
typedef DateChangedCallback = void Function(DateTime selectedDate);

class DtnDropdown extends StatefulWidget {
  final String label;
  final DateChangedCallback? onDateChanged;
  final DateTime? initialDate;
  final int startYear;
  final int endYear;

  DtnDropdown({
    super.key,
    this.label = "Date de naissance",
    this.onDateChanged,
    this.initialDate,
    this.startYear = 1960,
  }) : endYear = DateTime.now().year;

  @override
  State<DtnDropdown> createState() => _DtnDropdownState();
}

class _DtnDropdownState extends State<DtnDropdown> {
  int? _day;
  int? _month;
  int? _year;

  @override
  void initState() {
    super.initState();
    if (widget.initialDate != null) {
      _day = widget.initialDate!.day;
      _month = widget.initialDate!.month;
      _year = widget.initialDate!.year;
    }
  }

  void _emitDateIfComplete() {
    if (_day != null && _month != null && _year != null) {
      widget.onDateChanged?.call(
        DateTime(_year!, _month!, _day!),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        InputHeadTitle(title: widget.label),
        const SizedBox(height: 8),
        DropdownDatePicker(
          locale: "fr_FR",
          dateformatorder: OrderFormat.dmy,
          isDropdownHideUnderline: true,
          menuHeight: 300,
          inputDecoration: InputDecoration(
            enabledBorder: theme.inputDecorationTheme.enabledBorder,
            focusedBorder: theme.inputDecorationTheme.focusedBorder,
            contentPadding: const EdgeInsets.all(8),
          ),
          startYear: widget.startYear,
          endYear: widget.endYear,
          selectedDay: _day,
          selectedMonth: _month,
          selectedYear: _year,
          hintDay: 'Jour',
          hintMonth: 'Mois',
          hintYear: 'Année',
    
          onChangedDay: (value) {
            setState(() => _day = int.tryParse(value ?? ''));
            _emitDateIfComplete();
          },
          onChangedMonth: (value) {
            setState(() => _month = int.tryParse(value ?? ''));
            _emitDateIfComplete();
          },
          onChangedYear: (value) {
            setState(() => _year = int.tryParse(value ?? ''));
            _emitDateIfComplete();
          },
        ),
      ],
    );
  }
}
