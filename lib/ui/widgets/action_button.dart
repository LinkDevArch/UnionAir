import 'package:material_ui/material_ui.dart';

import '../animations/press_feedback.dart';
import '../theme/colors.dart';
import '../theme/typography.dart';
import 'interaction_tint.dart';

class ActionButton extends StatelessWidget {
  const ActionButton(
    this.label,
    this.onPressed, {
    super.key,
    this.outline = false,
    this.color = blue,
    this.height = 46,
    this.radius = 12,
    this.fontSize = 15,
    this.weight = FontWeight.w600,
  });

  final String label;
  final VoidCallback? onPressed;
  final bool outline;
  final Color color;
  final double height;
  final double radius;
  final double fontSize;
  final FontWeight weight;

  @override
  Widget build(BuildContext context) {
    final shape = RoundedRectangleBorder(
      borderRadius: BorderRadius.circular(radius),
    );
    final textStyle = TextStyle(
      fontFamily: 'Poppins',
      fontFamilyFallback: symbolFontFallback,
      fontSize: fontSize,
      fontWeight: weight,
    );
    return SizedBox(
      width: double.infinity,
      child: PressFeedback(
        shade: true,
        builder: (states) => outline
            ? OutlinedButton(
                onPressed: onPressed,
                statesController: states,
                style:
                    OutlinedButton.styleFrom(
                      foregroundColor: color,
                      backgroundColor: Colors.white,
                      minimumSize: Size(0, height),
                      shape: shape,
                      side: BorderSide(
                        color: onPressed == null ? borderColor : color,
                      ),
                      textStyle: textStyle,
                      padding: const EdgeInsets.symmetric(
                        horizontal: 10,
                        vertical: 7,
                      ),
                    ).copyWith(
                      overlayColor: interactionTint(color, shadeOnPress: false),
                      splashFactory: NoSplash.splashFactory,
                    ),
                child: Text(label, textAlign: TextAlign.center),
              )
            : FilledButton(
                onPressed: onPressed,
                statesController: states,
                style:
                    FilledButton.styleFrom(
                      backgroundColor: color,
                      foregroundColor: Colors.white,
                      disabledBackgroundColor: const Color(0xFFDEE7F1),
                      disabledForegroundColor: muted,
                      minimumSize: Size(0, height),
                      shape: shape,
                      textStyle: textStyle,
                      padding: const EdgeInsets.symmetric(
                        horizontal: 10,
                        vertical: 7,
                      ),
                    ).copyWith(
                      overlayColor: interactionTint(
                        Colors.white,
                        shadeOnPress: false,
                      ),
                      splashFactory: NoSplash.splashFactory,
                    ),
                child: Text(label, textAlign: TextAlign.center),
              ),
      ),
    );
  }
}
