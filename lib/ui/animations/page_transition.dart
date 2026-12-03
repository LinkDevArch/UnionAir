import 'package:material_ui/material_ui.dart';

import 'motion.dart';

class UnionAirPageTransition extends PageTransitionsBuilder {
  const UnionAirPageTransition();

  @override
  Duration get transitionDuration => motionStandard;

  @override
  Duration get reverseTransitionDuration => const Duration(milliseconds: 180);

  @override
  Widget buildTransitions<T>(
    PageRoute<T> route,
    BuildContext context,
    Animation<double> animation,
    Animation<double> secondaryAnimation,
    Widget child,
  ) {
    if (reducesMotion(context)) return child;
    final eased = animation.drive(CurveTween(curve: motionEase));
    return FadeTransition(
      opacity: eased,
      child: SlideTransition(
        position: eased.drive(
          Tween(begin: const Offset(0, .024), end: Offset.zero),
        ),
        child: child,
      ),
    );
  }
}
