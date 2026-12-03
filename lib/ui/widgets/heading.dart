import 'package:material_ui/material_ui.dart';

import '../theme/colors.dart';
import 'copy.dart';

class Heading extends StatelessWidget {
  const Heading(this.title, {super.key, this.subtitle, this.size = 23});

  final String title;
  final String? subtitle;
  final double size;

  @override
  Widget build(BuildContext context) => Column(
    crossAxisAlignment: CrossAxisAlignment.start,
    children: [
      Semantics(
        header: true,
        child: Copy(title, size: size, weight: FontWeight.w600),
      ),
      if (subtitle case final text?) ...[
        const SizedBox(height: 5),
        Copy(text, size: 13, color: muted, weight: FontWeight.w400),
      ],
    ],
  );
}
