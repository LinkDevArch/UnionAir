import 'package:material_ui/material_ui.dart';

import '../theme/colors.dart';
import 'copy.dart';

class LabelValue extends StatelessWidget {
  const LabelValue(this.label, this.value, {super.key, this.accent = false});

  final String label;
  final String value;
  final bool accent;

  @override
  Widget build(BuildContext context) => Row(
    crossAxisAlignment: CrossAxisAlignment.start,
    children: [
      Expanded(
        child: Copy(
          label,
          size: accent ? 17 : 13,
          color: accent ? blue : muted,
        ),
      ),
      const SizedBox(width: 9),
      Expanded(
        child: Copy(
          value,
          size: accent ? 21 : 13,
          color: accent ? blue : navy,
          weight: FontWeight.w600,
          align: TextAlign.end,
        ),
      ),
    ],
  );
}
