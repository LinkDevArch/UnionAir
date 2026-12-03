import 'package:flutter/foundation.dart' show defaultTargetPlatform;
import 'package:material_ui/material_ui.dart';

bool usesDesktopLayout(BuildContext context) =>
    MediaQuery.sizeOf(context).width >= 900 &&
    defaultTargetPlatform != TargetPlatform.android &&
    defaultTargetPlatform != TargetPlatform.iOS;

List<Widget> responsiveColumns(
  BuildContext context, {
  required List<Widget> first,
  required List<Widget> second,
  int firstFlex = 1,
  int secondFlex = 1,
  double mobileGap = 14,
}) {
  if (!usesDesktopLayout(context)) {
    return [...first, SizedBox(height: mobileGap), ...second];
  }
  return [
    Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Expanded(
          flex: firstFlex,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: first,
          ),
        ),
        const SizedBox(width: 28),
        Expanded(
          flex: secondFlex,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: second,
          ),
        ),
      ],
    ),
  ];
}
