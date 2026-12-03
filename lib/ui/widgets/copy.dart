import 'package:material_ui/material_ui.dart';

import '../theme/colors.dart';

class Copy extends StatelessWidget {
  const Copy(
    this.text, {
    super.key,
    this.size = 14,
    this.weight = FontWeight.w500,
    this.color = navy,
    this.align,
    this.maxLines,
    this.height = 1.4,
  });

  final String text;
  final double size;
  final FontWeight weight;
  final Color color;
  final TextAlign? align;
  final int? maxLines;
  final double height;

  @override
  Widget build(BuildContext context) => Text(
    text,
    textAlign: align,
    maxLines: maxLines,
    style: TextStyle(
      fontSize: size,
      fontWeight: weight,
      color: color,
      height: height,
    ),
  );
}
