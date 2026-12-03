import 'package:material_ui/material_ui.dart';

import '../animations/motion.dart';
import '../theme/colors.dart';

class Panel extends StatelessWidget {
  const Panel({
    super.key,
    required this.child,
    this.padding = const EdgeInsets.all(16),
    this.radius = 18,
    this.color = Colors.white,
    this.outline = borderColor,
    this.shadow = false,
  });

  final Widget child;
  final EdgeInsetsGeometry padding;
  final double radius;
  final Color color;
  final Color outline;
  final bool shadow;

  @override
  Widget build(BuildContext context) => AnimatedContainer(
    duration: motionDuration(context, motionQuick),
    curve: motionEase,
    width: double.infinity,
    padding: padding,
    decoration: BoxDecoration(
      color: color,
      borderRadius: BorderRadius.circular(radius),
      border: Border.all(color: outline),
      boxShadow: shadow
          ? const [
              BoxShadow(
                color: Color(0x0E172B45),
                blurRadius: 18,
                offset: Offset(0, 6),
              ),
            ]
          : null,
    ),
    child: child,
  );
}
