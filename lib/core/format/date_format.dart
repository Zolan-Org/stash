import 'package:stash/core/l10n/app_copy.dart';
import 'package:stash/l10n/app_localizations.dart';

String formatMonth(AppLocalizations l10n, DateTime date) {
  return '${l10n.fullMonth(date.month)} ${date.year}';
}

String formatShortDate(AppLocalizations l10n, DateTime date) {
  return '${date.day} ${l10n.shortMonth(date.month)}';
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

String dueLabel(AppLocalizations l10n, int dueDay, DateTime now) {
  final days = daysUntilDue(dueDay, now);
  if (days == 0) {
    return l10n.dueToday;
  }
  if (days == 1) {
    return l10n.dueTomorrow;
  }
  if (days <= 5) {
    return l10n.dueInDays(days);
  }
  final day = l10n.localeName.startsWith('my') ? '$dueDay' : ordinalDay(dueDay);
  return l10n.dueOnDay(day);
}
