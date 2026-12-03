import 'package:material_ui/material_ui.dart';

import '../animations/press_feedback.dart';
import '../theme/colors.dart';
import 'interaction_tint.dart';

class TapSurface extends StatelessWidget {
  const TapSurface({
    super.key,
    required this.onTap,
    required this.child,
    this.borderRadius = BorderRadius.zero,
    this.tint = blue,
  });

  final VoidCallback? onTap;
  final Widget child;
  final BorderRadius borderRadius;
  final Color tint;

  @override
  Widget build(BuildContext context) {
    if (onTap == null) return child;
    return PressFeedback(
      pressedScale: .98,
      builder: (states) => InkWell(
        statesController: states,
        onTap: onTap,
        borderRadius: borderRadius,
        overlayColor: interactionTint(tint),
        splashFactory: NoSplash.splashFactory,
        child: child,
      ),
    );
  }
}
