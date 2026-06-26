import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

class DateUtility {
  static const String yyyyMMdd = 'yyyy-MM-dd';
  static const String day = 'd';
  static const String mnth = 'MMMM';
  static const String year = 'y';

  getFormattedDate(DateTime? dateTime, {String dateFormat = yyyyMMdd}) {
    if (dateTime == null) {
      return '';
    }
    return DateFormat(dateFormat).format(dateTime);
  }

  getDateTimeFormString(String date, {String dateFormat = yyyyMMdd}) {
    if (date == '') {
      return null;
    }
    return DateFormat(dateFormat).parse(date);
  }

  static Future<DateTime?> selectDate(BuildContext context,
      {DateTime? startDate, DateTime? endDate, DateTime? initialDate}) async {
    final DateTime? picked = await showDatePicker(
        context: context,
        initialDate: initialDate ?? DateTime.now(),
        firstDate: startDate ?? DateTime(2015, 8),
        lastDate: endDate ?? DateTime(2101));
    return picked;
  }

  static String getDayOfMonthSuffix(int dayNum) {
    if (!(dayNum >= 1 && dayNum <= 31)) {
      throw Exception('Invalid day of month');
    }

    if (dayNum >= 11 && dayNum <= 13) {
      return 'th';
    }

    switch (dayNum % 10) {
      case 1:
        return 'st';
      case 2:
        return 'nd';
      case 3:
        return 'rd';
      default:
        return 'th';
    }
  }
}
