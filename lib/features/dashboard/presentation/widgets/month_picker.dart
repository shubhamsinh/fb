import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

class MonthPicker extends StatefulWidget {
  final Function(DateTime, DateTime) onRangeSelected;
  final List<DateTime> initiallySelected; // 👈 new param

  const MonthPicker({
    Key? key,
    required this.onRangeSelected,
    this.initiallySelected = const [],
  }) : super(key: key);

  @override
  _MonthPickerState createState() => _MonthPickerState();
}

class _MonthPickerState extends State<MonthPicker> {
  late List<DateTime> selectedMonths;

  List<DateTime> get last12Months => List.generate(
    12,
    (index) => DateTime(DateTime.now().year, DateTime.now().month - index, 1),
  );

  @override
  void initState() {
    super.initState();
    // 👇 Pre-fill with already selected months
    selectedMonths = List.from(widget.initiallySelected);
  }

  void _onMonthTap(DateTime month) {
    setState(() {
      if (selectedMonths.contains(month)) {
        selectedMonths.remove(month);
      } else {
        if (selectedMonths.length < 2) {
          selectedMonths.add(month);
        } else {
          // Replace first with second, then add new
          selectedMonths[0] = selectedMonths[1];
          selectedMonths[1] = month;
        }
      }
    });

    if (selectedMonths.length == 2) {
      selectedMonths.sort((a, b) => a.compareTo(b));
      widget.onRangeSelected(selectedMonths.first, selectedMonths.last);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Wrap(
      spacing: 8,
      runSpacing: 8,
      children:
          last12Months.map((month) {
            final isSelected = selectedMonths.contains(month);
            return ChoiceChip(
              label: Text(DateFormat('MMM yyyy').format(month)),
              selected: isSelected,
              onSelected: (_) => _onMonthTap(month),
              selectedColor: Colors.blue.shade100,
              labelStyle: TextStyle(
                fontWeight: isSelected ? FontWeight.bold : FontWeight.normal,
              ),
            );
          }).toList(),
    );
  }
}
