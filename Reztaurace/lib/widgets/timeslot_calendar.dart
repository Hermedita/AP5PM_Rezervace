import 'package:flutter/material.dart';
import 'package:table_calendar/table_calendar.dart';

import 'package:reztaurace/models/timeSlot.dart';
import 'package:reztaurace/darkMode/setMode.dart';
import 'package:reztaurace/data/themes/colors.dart';

class TimeslotCalendar extends StatefulWidget {
  const TimeslotCalendar({
    super.key,
    required this.slots,
    required this.selectedDay,
    required this.onDaySelected,
    this.locale,
  });

  final List<Timeslot> slots;
  final DateTime? selectedDay;
  final void Function(DateTime day) onDaySelected;

  final String? locale;

  @override
  State<TimeslotCalendar> createState() => _TimeslotCalendarState();
}

class _TimeslotCalendarState extends State<TimeslotCalendar> {
  late DateTime _focusedDay;
  Map<DateTime, List<Timeslot>> _byDay = {};

  static DateTime _dateOnly(DateTime d) => DateTime(d.year, d.month, d.day);

  @override
  void initState() {
    super.initState();
    _rebuildIndex();
    _focusedDay = widget.selectedDay ?? _firstDay;
  }

  @override
  void didUpdateWidget(covariant TimeslotCalendar oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.slots != widget.slots) _rebuildIndex();
    if (widget.selectedDay != null &&
        !isSameDay(widget.selectedDay, oldWidget.selectedDay)) {
      _focusedDay = widget.selectedDay!;
    }
    _focusedDay = _clamp(_focusedDay);
  }

  void _rebuildIndex() {
    final map = <DateTime, List<Timeslot>>{};
    for (final s in widget.slots) {
      map.putIfAbsent(_dateOnly(s.from), () => []).add(s);
    }
    _byDay = map;
  }

  DateTime get _firstDay {
    if (_byDay.isEmpty) return _dateOnly(DateTime.now());
    return _byDay.keys.reduce((a, b) => a.isBefore(b) ? a : b);
  }

  DateTime get _lastDay {
    if (_byDay.isEmpty) {
      return _dateOnly(DateTime.now()).add(const Duration(days: 30));
    }
    return _byDay.keys.reduce((a, b) => a.isAfter(b) ? a : b);
  }

  DateTime _clamp(DateTime d) {
    if (d.isBefore(_firstDay)) return _firstDay;
    if (d.isAfter(_lastDay)) return _lastDay;
    return d;
  }

  List<Timeslot> _slotsFor(DateTime day) => _byDay[_dateOnly(day)] ?? const [];

  Widget _cell(
    DateTime day, {
    required Color bg,
    required Color fg,
    Border? border,
    FontWeight? weight,
  }) {
    return Container(
      margin: const EdgeInsets.all(3),
      alignment: Alignment.center,
      decoration: BoxDecoration(
        color: bg,
        border: border,
        borderRadius: BorderRadius.circular(8),
      ),
      child: Text(
        '${day.day}',
        style: TextStyle(color: fg, fontWeight: weight),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final freeColor = isDarkMode ? baseAppCervena : titlesSvetleModra;
    final onSurface = Theme.of(context).colorScheme.onSurface;

    return LayoutBuilder(
      builder: (context, constraints) {
        final cellSize = constraints.maxWidth / 7;

        return TableCalendar<Timeslot>(
          rowHeight: cellSize,
          locale: widget.locale,
          firstDay: _firstDay,
          lastDay: _lastDay,
          focusedDay: _clamp(_focusedDay),
          startingDayOfWeek: StartingDayOfWeek.monday,
          calendarFormat: CalendarFormat.month,
          availableCalendarFormats: const {CalendarFormat.month: 'Měsíc'},
          headerStyle: const HeaderStyle(
            formatButtonVisible: false,
            titleCentered: true,
          ),
          calendarStyle: const CalendarStyle(outsideDaysVisible: false),

          selectedDayPredicate: (day) => isSameDay(day, widget.selectedDay),
          enabledDayPredicate: (day) => _slotsFor(day).isNotEmpty,
          eventLoader: _slotsFor,
          onDaySelected: (selected, focused) {
            setState(() => _focusedDay = focused);
            widget.onDaySelected(_dateOnly(selected));
          },
          onPageChanged: (focused) => _focusedDay = focused,
          calendarBuilders: CalendarBuilders<Timeslot>(
            defaultBuilder: (context, day, _) {
              final hasFree = _slotsFor(day).any((s) => !s.isBooked);
              return _cell(
                day,
                bg: (hasFree ? freeColor : Colors.grey).withValues(alpha: 0.12),
                fg: onSurface,
              );
            },

            selectedBuilder: (context, day, _) => _cell(
              day,
              bg: freeColor,
              fg: isDarkMode ? Colors.white : Colors.black,
              weight: FontWeight.bold,
            ),

            todayBuilder: (context, day, _) => _cell(
              day,
              bg: freeColor.withValues(alpha: 0.12),
              fg: onSurface,
              border: Border.all(color: freeColor, width: 2),
              weight: FontWeight.bold,
            ),

            disabledBuilder: (context, day, _) => _cell(
              day,
              bg: Colors.transparent,
              fg: onSurface.withValues(alpha: 0.25),
            ),
            outsideBuilder: (context, day, _) => const SizedBox.shrink(),
            markerBuilder: (context, day, slots) {
              if (slots.isEmpty) return null;
              final isSelected = isSameDay(day, widget.selectedDay);
              final hasFree = slots.any((s) => !s.isBooked);
              final dotColor = isSelected
                  ? (isDarkMode ? choiceCervenaDarker : baseAppModra)
                  : (hasFree ? freeColor : Colors.grey);

              return Positioned(
                bottom: 7,
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: List.generate(
                    slots.length.clamp(1, 3),
                    (_) => Container(
                      width: 4,
                      height: 4,
                      margin: const EdgeInsets.symmetric(horizontal: 1),
                      decoration:
                          BoxDecoration(color: dotColor, shape: BoxShape.circle),
                    ),
                  ),
                ),
              );
            },
          ),
        );
      },
    );
  }
}