import 'package:flutter/foundation.dart';
import 'package:flutter/scheduler.dart';
import 'package:flutter/services.dart';
import 'package:material_ui/material_ui.dart';

const motionQuick = Duration(milliseconds: 130);
const motionStandard = Duration(milliseconds: 240);
const motionEase = Curves.easeOutCubic;

bool reducesMotion(BuildContext context) =>
    MediaQuery.disableAnimationsOf(context) ||
    MediaQuery.reduceMotionOf(context);

Duration motionDuration(BuildContext context, Duration duration) =>
    reducesMotion(context) ? Duration.zero : duration;

void playSelectionFeedback() {
  if (kIsWeb) return;
  if (defaultTargetPlatform == TargetPlatform.android ||
      defaultTargetPlatform == TargetPlatform.iOS) {
    HapticFeedback.selectionClick();
  }
}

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

class PressFeedback extends StatefulWidget {
  const PressFeedback({
    super.key,
    required this.builder,
    this.pressedScale = .96,
    this.shade = false,
  });

  final Widget Function(WidgetStatesController states) builder;
  final double pressedScale;
  final bool shade;

  @override
  State<PressFeedback> createState() => _PressFeedbackState();
}

class _PressFeedbackState extends State<PressFeedback>
    with SingleTickerProviderStateMixin {
  final _states = WidgetStatesController();
  late final _press = AnimationController(
    vsync: this,
    duration: const Duration(milliseconds: 155),
  );
  bool _pressed = false;

  @override
  void initState() {
    super.initState();
    _states.addListener(_updatePress);
  }

  void _updatePress() {
    final pressed = _states.value.contains(WidgetState.pressed);
    if (pressed == _pressed) return;
    if (SchedulerBinding.instance.schedulerPhase ==
        SchedulerPhase.persistentCallbacks) {
      SchedulerBinding.instance.addPostFrameCallback((_) {
        if (mounted) _updatePress();
      });
      return;
    }
    _pressed = pressed;
    if (pressed) {
      _press.value = 1;
    } else {
      _press.animateBack(0, curve: Curves.easeInOutCubic);
    }
  }

  @override
  void dispose() {
    _states.dispose();
    _press.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) => AnimatedBuilder(
    animation: _press,
    child: widget.builder(_states),
    builder: (context, child) => Transform.scale(
      scale: reducesMotion(context)
          ? 1
          : 1 - (1 - widget.pressedScale) * _press.value,
      transformHitTests: false,
      child: widget.shade
          ? ColorFiltered(
              colorFilter: ColorFilter.mode(
                Colors.black.withValues(alpha: .15 * _press.value),
                BlendMode.srcATop,
              ),
              child: child,
            )
          : child,
    ),
  );
}
