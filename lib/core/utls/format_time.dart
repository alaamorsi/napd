import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart' show DateUtils;
import 'package:intl/intl.dart';

abstract class FormatTime {
  /// Clock time under a message, e.g. `6:20 م`.
  static String formatClock(Timestamp timestamp) =>
      DateFormat('h:mm a', 'ar').format(timestamp.toDate());

  /// Heading above the messages of one day: today, yesterday, a weekday within
  /// the last week, otherwise the date.
  static String formatDay(Timestamp timestamp, {DateTime? now}) {
    final date = timestamp.toDate();
    final today = now ?? DateTime.now();
    // UTC keeps every day 24 hours long, whatever daylight saving does.
    final days =
        DateTime.utc(
          today.year,
          today.month,
          today.day,
        ).difference(DateTime.utc(date.year, date.month, date.day)).inDays;

    if (days == 0) return 'اليوم';
    if (days == 1) return 'أمس';
    if (days > 1 && days < 7) return DateFormat('EEEE', 'ar').format(date);
    return DateFormat('d/M/y').format(date);
  }

  static bool isSameDay(Timestamp a, Timestamp b) =>
      DateUtils.isSameDay(a.toDate(), b.toDate());
}
