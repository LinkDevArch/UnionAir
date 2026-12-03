String money(int amount) {
  final digits = amount.toString();
  return '\$${digits.replaceAllMapped(RegExp(r'\B(?=(\d{3})+(?!\d))'), (_) => '.')}';
}

String dateLabel(DateTime date, {bool weekday = false, bool year = false}) {
  const weekdays = ['Lun', 'Mar', 'Mié', 'Jue', 'Vie', 'Sáb', 'Dom'];
  const months = [
    'ene',
    'feb',
    'mar',
    'abr',
    'may',
    'jun',
    'jul',
    'ago',
    'sep',
    'oct',
    'nov',
    'dic',
  ];
  final prefix = weekday ? '${weekdays[date.weekday - 1]}, ' : '';
  final suffix = year ? ' ${date.year}' : '';
  return '$prefix${date.day} ${months[date.month - 1]}$suffix';
}
