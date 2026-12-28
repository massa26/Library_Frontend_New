const _months = [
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

String formatPrice(double value) => '\$${value.toStringAsFixed(2)}';

String formatDate(DateTime date) =>
    '${_months[date.month - 1]} ${date.day}, ${date.year}';

DateTime? parseDate(String text) {
  final trimmed = text.trim();
  final iso = DateTime.tryParse(trimmed);
  if (iso != null) return iso;

  final parts = trimmed.replaceAll(',', '').split(' ');
  if (parts.length != 3) return null;
  final monthIndex = _months.indexOf(parts[0]);
  final day = int.tryParse(parts[1]);
  final year = int.tryParse(parts[2]);
  if (monthIndex == -1 || day == null || year == null) return null;
  return DateTime(year, monthIndex + 1, day);
}
