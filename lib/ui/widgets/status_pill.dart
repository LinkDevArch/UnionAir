import 'package:material_ui/material_ui.dart';

import '../theme/colors.dart';
import 'copy.dart';

class StatusPill extends StatelessWidget {
  const StatusPill(
    this.text, {
    super.key,
    this.color = blue,
    this.background = paleBlue,
  });

  final String text;
  final Color color;
  final Color background;

  @override
  Widget build(BuildContext context) => Container(
    padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 4),
    decoration: BoxDecoration(
      color: background,
      borderRadius: BorderRadius.circular(20),
    ),
    child: Copy(
      text,
      size: 10,
      weight: FontWeight.w600,
      color: color,
      align: TextAlign.center,
    ),
  );
}
