class Exam {
  final String subjectName;
  final DateTime dateTime;
  final List<String> rooms;

  const Exam({
    required this.subjectName,
    required this.dateTime,
    required this.rooms,
  });

  bool get isPast => dateTime.isBefore(DateTime.now());

  String get formattedDate {
    final d = dateTime.day.toString().padLeft(2, '0');
    final m = dateTime.month.toString().padLeft(2, '0');
    return '$d.$m.${dateTime.year}';
  }

  String get formattedTime {
    final h = dateTime.hour.toString().padLeft(2, '0');
    final min = dateTime.minute.toString().padLeft(2, '0');
    return '$h:$min';
  }

  String get roomsText => rooms.join(', ');

  
  String get timeRemainingText {
    final diff = dateTime.difference(DateTime.now());
    if (diff.isNegative) {
      return 'Испитот е веќе поминат';
    }
    final days = diff.inDays;
    final hours = diff.inHours.remainder(24);
    return '$days дена, $hours часа';
  }
}