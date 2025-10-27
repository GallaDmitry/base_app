String getStringDate(DateTime date) {
  return '${date.day.toString().padLeft(2, '0')}/${date.month.toString().padLeft(2, '0')}/${date.year}';
}

String getStringDateDB(String date) {
  final components = date.split('/');
  return '${components[2]}-${components[1]}-${components[0]}';
}

String getStringTime(DateTime date) {
  return '${date.hour.toString().padLeft(2, '0')}:${date.minute.toString().padLeft(2, '0')}';
}
DateTime addMonthsToDate(DateTime date, int months) {
  return DateTime(date.year, date.month + months, date.day);
}

String formatDate(String date){
  final components = date.split('-');
  return '${components[2]}-${components[1]}-${components[0]}';
}


String getStringDateForRequest(DateTime date) {
  return '${date.day.toString().padLeft(2, '0')}-${date.month.toString().padLeft(2, '0')}-${date.year}';
}
DateTime getYesterdaysDate() {
  return DateTime.now().subtract(const Duration(days: 1));
}

DateTime getFirstDayOfMonth() {
  return DateTime(DateTime.now().year, DateTime.now().month, 1);
}

DateTime getFirstDayOfYear() {
  return DateTime(DateTime.now().year, 1, 1);
}

distanceInDays(String dateString) {
  DateTime date = DateTime.parse(dateString);
  return DateTime.now().difference(date).inDays;
}