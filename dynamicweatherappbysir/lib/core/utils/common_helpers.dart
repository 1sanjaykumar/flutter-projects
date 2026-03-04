import 'dart:math';

import 'package:flutter/material.dart';
import 'package:intl/intl.dart';


double calculateDistance(
    String lat1Str, String lon1Str, String lat2Str, String lon2Str) {
  const double radiusOfEarthKm = 6371;

  
  double lat1 = double.parse(lat1Str);
  double lon1 = double.parse(lon1Str);
  double lat2 = double.parse(lat2Str);
  double lon2 = double.parse(lon2Str);

  
  double lat1Rad = lat1 * pi / 180;
  double lon1Rad = lon1 * pi / 180;
  double lat2Rad = lat2 * pi / 180;
  double lon2Rad = lon2 * pi / 180;

  
  double latDiff = lat2Rad - lat1Rad;
  double lonDiff = lon2Rad - lon1Rad;

  
  double a = sin(latDiff / 2) * sin(latDiff / 2) +
      cos(lat1Rad) * cos(lat2Rad) * sin(lonDiff / 2) * sin(lonDiff / 2);

  double c = 2 * atan2(sqrt(a), sqrt(1 - a));

  
  double distance = radiusOfEarthKm * c;

  
  return (distance * 100).roundToDouble() / 100;
}

String getFormattedDateRange({DateTime? start, DateTime? end}) {
  
  final now = start ?? DateTime.now();
  final tomorrow = end ?? now.add(Duration(days: 1));

  final formatter = DateFormat('dd MMM');

  final formattedToday = formatter.format(now);
  final formattedTomorrow = formatter.format(tomorrow);

  return '$formattedToday - $formattedTomorrow';
}

String getFormattedDateRangeFromString({
  String? start,
  String? end,
}) {
  
  final inputFormat = DateFormat('yyyy-MM-dd'); 

  
  DateTime startDate;
  try {
    startDate = start != null ? inputFormat.parse(start) : DateTime.now();
  } catch (_) {
    startDate = DateTime.now();
  }

  
  DateTime endDate;
  try {
    endDate = end != null ? inputFormat.parse(end) : startDate.add(Duration(days: 1));
  } catch (_) {
    endDate = startDate.add(Duration(days: 1));
  }

  
  final outputFormat = DateFormat('dd MMM');
  final formattedStart = outputFormat.format(startDate);
  final formattedEnd = outputFormat.format(endDate);

  return '$formattedStart - $formattedEnd';
}


String formatDateToDayDateMonth(String dateString) {
  try {
    final inputFormat = DateFormat('yyyy-MM-dd');
    final date = inputFormat.parse(dateString);
    final outputFormat = DateFormat('EEE, dd MMM');
    return outputFormat.format(date);
  } catch (e) {
    return 'Invalid date';
  }
}

String formatYMDtoDMY(String dateString) {
  try {
    final inputFormat = DateFormat('yyyy-MM-dd');
    final date = inputFormat.parse(dateString);
    final outputFormat = DateFormat('dd-MM-yyyy');
    return outputFormat.format(date);
  } catch (e) {
    return 'Invalid date';
  }
}



String maskMobileNumber(String number) {
  if (number.length != 10) return number; // Return original if not 10 digits
  return '${number[0]}*****${number.substring(6)}';
}


String formatDateToDayDateMonth2(String dateString) {
  try {
    final inputFormat = DateFormat('yyyy-MM-dd HH:mm:ss');
    final date = inputFormat.parse(dateString);
    final outputFormat = DateFormat('EEE, dd MMM');
    return outputFormat.format(date);
  } catch (e) {
    return 'Invalid date';
  }
}


String formatDateToTime(String dateString) {
  try {
    final inputFormat = DateFormat('yyyy-MM-dd HH:mm:ss');
    final date = inputFormat.parse(dateString);
    final outputFormat = DateFormat('h:mm a', 'en_IN'); // Use Indian locale
    return outputFormat.format(date);
  } catch (e) {
    return 'Invalid date';
  }
}





String formatDateTime(String dateTime) {
  DateTime parsedDate = DateTime.parse(dateTime);
  String formattedDate = DateFormat("dd MMM yyyy h:mm a").format(parsedDate);
  return formattedDate.toLowerCase(); // Convert AM/PM to lowercase
}



String convertTo12HourFormat(String time24) {
  try {
    final inputFormat = DateFormat('HH:mm:ss');
    final outputFormat = DateFormat('h:mm a');  // 'a' for AM/PM

    final dateTime = inputFormat.parse(time24);
    return outputFormat.format(dateTime);
  } catch (e) {
    print('Error parsing time: $e');
    return 'Invalid Time'; // Or handle the error as needed
  }
}




int calculateCalendarDaysBetween(DateTime from, DateTime to) {
  final DateTime fromDateOnly = DateTime(from.year, from.month, from.day);
  final DateTime toDateOnly = DateTime(to.year, to.month, to.day);
  final Duration difference = toDateOnly.difference(fromDateOnly);
  return difference.inDays;
}

Color hexStringToColor(String hex) {
  if (hex.isEmpty) {
    return Color(int.parse("0xFFF82E4B")); 
  }

  hex = hex.replaceAll("#", "");
  return Color(int.parse("0xFF$hex"));
}

int createUniqueId() {
  return DateTime.now().millisecondsSinceEpoch.remainder(100000);
}

int calculateDaysFromNow(String endDate) {
  final dateFormat = DateFormat('yyyy-MM-dd');

  DateTime end = dateFormat.parse(endDate);

  DateTime currentDate = DateTime.now();
  DateTime today =
      DateTime(currentDate.year, currentDate.month, currentDate.day);

  int daysLeft = end.difference(today).inDays;

  return daysLeft;
}

