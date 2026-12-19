String formatCount(num value) {
  final rounded = value.round();
  final negative = rounded < 0;
  final digits = rounded.abs().toString();
  final buffer = StringBuffer();
  for (var index = 0; index < digits.length; index++) {
    final remaining = digits.length - index;
    if (index > 0 && remaining % 3 == 0) {
      buffer.write(',');
    }
    buffer.write(digits[index]);
  }
  return negative ? '-$buffer' : buffer.toString();
}

String formatDayLabel(DateTime date) {
  const weekdays = [
    'MONDAY',
    'TUESDAY',
    'WEDNESDAY',
    'THURSDAY',
    'FRIDAY',
    'SATURDAY',
    'SUNDAY',
  ];
  const months = [
    'JAN',
    'FEB',
    'MAR',
    'APR',
    'MAY',
    'JUN',
    'JUL',
    'AUG',
    'SEP',
    'OCT',
    'NOV',
    'DEC',
  ];
  return '${weekdays[date.weekday - 1]}, ${date.day} ${months[date.month - 1]}';
}

String formatMacro(num value) => value.round().toString();

/// The day heading for the date switcher: "TODAY · FRIDAY, 19 DEC",
/// "YESTERDAY · THU..." or just the weekday label for earlier days.
String formatDayHeading(DateTime date, DateTime today) {
  final label = formatDayLabel(date);
  final diff = dateOnly(today).difference(dateOnly(date)).inDays;
  if (diff == 0) {
    return 'TODAY · $label';
  }
  if (diff == 1) {
    return 'YESTERDAY · $label';
  }
  return label;
}

/// Local midnight of [date]'s calendar day.
DateTime dateOnly(DateTime date) => DateTime(date.year, date.month, date.day);

/// `yyyy-MM-dd` for the local calendar day of [date] (Postgres `date` text).
String isoDay(DateTime date) =>
    '${date.year.toString().padLeft(4, '0')}-'
    '${date.month.toString().padLeft(2, '0')}-'
    '${date.day.toString().padLeft(2, '0')}';

/// Two letters for an avatar: first + last word ("Jayish Satheesh" -> JS),
/// else the first two letters of a single word ("Riya" -> RI).
String initialsOf(String name) {
  final words = name.trim().split(RegExp(r'\s+')).where((w) => w.isNotEmpty);
  if (words.isEmpty) {
    return '?';
  }
  String take(String word, int n) => String.fromCharCodes(word.runes.take(n));
  final letters = words.length == 1
      ? take(words.first, 2)
      : take(words.first, 1) + take(words.last, 1);
  return letters.toUpperCase();
}

/// "Just now", "5 min ago", "3 h ago", "Yesterday", "4 days ago".
String relativeTime(DateTime at, DateTime now) {
  final diff = now.difference(at);
  if (diff.inMinutes < 1) {
    return 'Just now';
  }
  if (diff.inMinutes < 60) {
    return '${diff.inMinutes} min ago';
  }
  final days = DateTime(
    now.year,
    now.month,
    now.day,
  ).difference(DateTime(at.year, at.month, at.day)).inDays;
  return switch (days) {
    0 => '${diff.inHours} h ago',
    1 => 'Yesterday',
    _ => '$days days ago',
  };
}
