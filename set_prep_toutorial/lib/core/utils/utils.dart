
// import 'package:url_launcher/url_launcher.dart';

import '../error/app_failures.dart';

String mapFailureToMessage(Failure failure) {
  switch (failure) {
    case ServerFailure():
      return 'Server Error: ${failure.message}';
    case NetworkFailure():
      return 'Network Error: ${failure.message}';
    default:
      return 'Unexpected Error';
  }
}

// void launchDialer(String phoneNumber) async {
//   final Uri phoneUri = Uri(scheme: 'tel', path: phoneNumber);
//   await launchUrl(phoneUri);
// }

String calculateExperience(DateTime startDate) {
  DateTime now = DateTime.now();
  int totalMonths =
      (now.year - startDate.year) * 12 + (now.month - startDate.month);
  double experienceInYears = totalMonths / 12;

  return experienceInYears % 1 == 0
      ? experienceInYears.toInt().toString() // Return integer if .0
      : experienceInYears.toStringAsFixed(1); // Return decimal otherwise
}

DateTime parseTime(String timeString, DateTime date) {
  final parts = timeString.split(':');
  return DateTime(
    date.year,
    date.month,
    date.day,
    int.parse(parts[0]),
    int.parse(parts[1]),
    int.parse(parts[2]),
  );
}

String convert12Hour(String time24) {
  // Split the time string into hours, minutes, and seconds
  final parts = time24.split(":");
  int hour = int.parse(parts[0]);
  String minutes = parts[1];

  // Determine AM or PM
  String period = hour >= 12 ? "PM" : "AM";

  // Convert hour to 12-hour format
  hour = hour % 12 == 0 ? 12 : hour % 12;

  // Return formatted string
  return "$hour:$minutes $period";
}

String convert12Hour2(String time24) {
  // Split the time string into hours, minutes, and seconds
  final parts = time24.split(":");
  int hour = int.parse(parts[0]);
  String minutes = parts[1];

  // Determine AM or PM
  String period = hour >= 12 ? "PM" : "AM";

  // Convert hour to 12-hour format
  hour = hour % 12 == 0 ? 12 : hour % 12;

  // Return formatted string
  return "$hour:$minutes";
}

String formatCountdown(int seconds) {
  int hours = seconds ~/ 3600;
  int minutes = (seconds % 3600) ~/ 60;
  int remainingSeconds = seconds % 60;

  String formattedHours = hours.toString().padLeft(2, '0');
  String formattedMinutes = minutes.toString().padLeft(2, '0');
  String formattedSeconds = remainingSeconds.toString().padLeft(2, '0');

  return '$formattedHours:$formattedMinutes:$formattedSeconds';
}

String timeAgo(DateTime dateTime) {
  final now = DateTime.now();
  final difference = now.difference(dateTime);
  if (difference.inMinutes < 1) {
    return 'Just now'; // Special case for less than a minute ago
  } else if (difference.inMinutes < 60) {
    return '${difference.inMinutes} min ago';
  } else if (difference.inHours < 24) {
    return '${difference.inHours} hour${difference.inHours > 1 ? 's' : ''} ago';
  } else if (difference.inDays < 7) {
    return '${difference.inDays} day${difference.inDays > 1 ? 's' : ''} ago';
  } else {
    return '${dateTime.day.toString().padLeft(2, '0')}-${dateTime.month.toString().padLeft(2, '0')}-${dateTime.year}';
  }
}

bool isSameDate(DateTime date1, DateTime date2) {
  return date1.year == date2.year &&
      date1.month == date2.month &&
      date1.day == date2.day;
}

bool isSameTime(DateTime date1, DateTime date2) {
  return date1.year == date2.year &&
      date1.month == date2.month &&
      date1.day == date2.day &&
      date1.hour == date2.hour &&
      date1.minute == date2.minute;
}
