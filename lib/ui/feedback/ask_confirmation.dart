import 'package:material_ui/material_ui.dart';

import '../animations/motion.dart';

Future<bool> askConfirmation(
  BuildContext context,
  String title,
  String message,
  String action, {
  String cancelLabel = 'Volver',
}) async {
  return await showDialog<bool>(
        context: context,
        animationStyle: AnimationStyle(
          duration: motionDuration(context, motionStandard),
          reverseDuration: motionDuration(context, motionQuick),
          curve: motionEase,
        ),
        builder: (context) => AlertDialog(
          title: Text(title),
          content: Text(message),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(context, false),
              child: Text(cancelLabel),
            ),
            FilledButton(
              onPressed: () => Navigator.pop(context, true),
              child: Text(action),
            ),
          ],
        ),
      ) ??
      false;
}
