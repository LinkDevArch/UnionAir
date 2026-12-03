import 'package:flutter/foundation.dart';
import 'package:flutter/services.dart';

void playSelectionFeedback() {
  if (kIsWeb) return;
  if (defaultTargetPlatform == TargetPlatform.android ||
      defaultTargetPlatform == TargetPlatform.iOS) {
    HapticFeedback.selectionClick();
  }
}
