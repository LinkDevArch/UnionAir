import 'package:material_ui/material_ui.dart';

import '../theme/colors.dart';
import 'art_icon.dart';
import 'copy.dart';

class Brand extends StatelessWidget {
  const Brand({
    super.key,
    this.white = false,
    this.large = false,
    this.compact = false,
    this.alignment = MainAxisAlignment.center,
  });

  final bool white;
  final bool large;
  final bool compact;
  final MainAxisAlignment alignment;

  @override
  Widget build(BuildContext context) => Semantics(
    header: true,
    child: Row(
      mainAxisAlignment: alignment,
      children: [
        ArtIcon(
          white ? 'logo-white' : 'logo-blue',
          size: compact ? 38 : (large ? 61 : 51),
        ),
        SizedBox(width: large ? 16 : 9),
        Flexible(
          child: Copy(
            'UnionAir',
            size: compact ? 24 : (large ? 32 : 30),
            color: white ? Colors.white : blue,
            weight: FontWeight.w600,
          ),
        ),
      ],
    ),
  );
}
