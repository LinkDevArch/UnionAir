import 'package:material_ui/material_ui.dart';

WidgetStateProperty<Color?> interactionTint(
  Color color, {
  bool shadeOnPress = true,
}) => WidgetStateProperty.resolveWith((states) {
  if (states.contains(WidgetState.disabled)) return null;
  if (states.contains(WidgetState.pressed)) {
    return shadeOnPress ? color.withValues(alpha: .18) : Colors.transparent;
  }
  if (states.contains(WidgetState.focused)) {
    return color.withValues(alpha: .16);
  }
  if (states.contains(WidgetState.hovered)) {
    return color.withValues(alpha: .09);
  }
  return null;
});
