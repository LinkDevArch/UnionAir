import 'package:flutter/scheduler.dart';
import 'package:material_ui/material_ui.dart';

import 'motion.dart';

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
