import 'package:material_ui/material_ui.dart';

import '../theme/colors.dart';
import 'art_icon.dart';
import 'copy.dart';
import 'tap_surface.dart';

class InfoTile extends StatelessWidget {
  const InfoTile(
    this.label,
    this.value, {
    super.key,
    required this.icon,
    this.placeholder,
    this.compactText = false,
    this.onTap,
    this.trailing,
  });

  final String label;
  final String? value;
  final String? placeholder;
  final bool compactText;
  final String icon;
  final VoidCallback? onTap;
  final Widget? trailing;

  @override
  Widget build(BuildContext context) => Material(
    color: fieldColor,
    borderRadius: BorderRadius.circular(9),
    child: TapSurface(
      onTap: onTap,
      borderRadius: BorderRadius.circular(9),
      child: Container(
        constraints: const BoxConstraints(minHeight: 46),
        padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
        child: Row(
          children: [
            ArtIcon(icon, color: navy, size: 21),
            const SizedBox(width: 9),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisSize: MainAxisSize.min,
                children: [
                  _fitText(Copy(label, size: 10, color: muted)),
                  _fitText(
                    Copy(
                      value ?? placeholder ?? 'Seleccionar',
                      size: 13,
                      color: value == null ? muted : navy,
                    ),
                  ),
                ],
              ),
            ),
            ?trailing,
          ],
        ),
      ),
    ),
  );

  Widget _fitText(Widget child) => compactText
      ? FittedBox(
          fit: BoxFit.scaleDown,
          alignment: AlignmentDirectional.centerStart,
          child: child,
        )
      : child;
}
