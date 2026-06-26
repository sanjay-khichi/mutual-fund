import 'package:intl/intl.dart';

class DateFormatter {
  static String stringToFormatDate(String inputDate) {
    DateTime date = DateTime.parse(inputDate);
    final DateFormat formatter = DateFormat('dd MMM yyyy');
    String formattedDate = formatter.format(date);
    return formattedDate;
  }

  static String stringToFormatDateWithDes(String inputDate) {
    DateTime date = DateTime.parse(inputDate);
    final DateFormat formatter = DateFormat('dd-MM-yyyy');
    String formattedDate = formatter.format(date);
    return formattedDate;
  }

  static String dayMonthYear(String inputDate) {
    if (inputDate != '') {
      DateTime dateTime = DateTime.parse(inputDate);
      String formattedDate = DateFormat('dd\'th\' MMM, yyyy').format(dateTime);
      return formattedDate;
    } else {
      return inputDate;
    }
  }

  static String formatMonthYearString(String inputDate) {
    if (inputDate != 'present' && inputDate != '') {
      List<String> parts = inputDate.split('-');
      String year = parts[0];
      String month = parts[1];
      String monthName = convertToMonthName(month);
      String result = '$monthName $year';
      return result;
    } else {
      return inputDate;
    }
  }

  static String convertToMonthName(String month) {
    switch (month) {
      case '01':
        return 'Jan';
      case '02':
        return 'Feb';
      case '03':
        return 'Mar';
      case '04':
        return 'Apr';
      case '05':
        return 'May';
      case '06':
        return 'Jun';
      case '07':
        return 'Jul';
      case '08':
        return 'Aug';
      case '09':
        return 'Sep';
      case '10':
        return 'Oct';
      case '11':
        return 'Nov';
      case '12':
        return 'Dec';
      default:
        return '';
    }
  }
}
