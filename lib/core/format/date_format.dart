const monthLabels = [
  'January',
  'February',
  'March',
  'April',
  'May',
  'June',
  'July',
  'August',
  'September',
  'October',
  'November',
  'December',
];

const shortMonthLabels = [
  'Jan',
  'Feb',
  'Mar',
  'Apr',
  'May',
  'Jun',
  'Jul',
  'Aug',
  'Sep',
  'Oct',
  'Nov',
  'Dec',
];

String formatMonth(DateTime date) {
  return '${monthLabels[date.month - 1]} ${date.year}';
}

String formatShortDate(DateTime date) {
  return '${date.day} ${shortMonthLabels[date.month - 1]}';
}

String ordinalDay(int day) {
  if (day >= 11 && day <= 13) {
    return '${day}th';
  }
  return switch (day % 10) {
    1 => '${day}st',
    2 => '${day}nd',
    3 => '${day}rd',
    _ => '${day}th',
  };
}

int daysLeftInMonth(DateTime now) {
  final lastDay = DateTime(now.year, now.month + 1, 0).day;
  return lastDay - now.day + 1;
}

int daysUntilDue(int dueDay, DateTime now) {
  final today = DateTime(now.year, now.month, now.day);
  final thisDue = _dueDate(now.year, now.month, dueDay);
  if (!thisDue.isBefore(today)) {
    return thisDue.difference(today).inDays;
  }
  final next = DateTime(now.year, now.month + 1, 1);
  return _dueDate(next.year, next.month, dueDay).difference(today).inDays;
}

DateTime _dueDate(int year, int month, int dueDay) {
  final lastDay = DateTime(year, month + 1, 0).day;
  final day = dueDay > lastDay ? lastDay : dueDay;
  return DateTime(year, month, day);
}

String dueLabel(int dueDay, DateTime now) {
  final days = daysUntilDue(dueDay, now);
  if (days == 0) {
    return 'Due today';
  }
  if (days == 1) {
    return 'Due tomorrow';
  }
  if (days <= 5) {
    return 'Due in $days days';
  }
  return 'Due on the ${ordinalDay(dueDay)}';
}
