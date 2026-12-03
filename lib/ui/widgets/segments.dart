import 'package:material_ui/material_ui.dart';

import '../animations/motion.dart';
import '../feedback/selection_feedback.dart';
import '../theme/colors.dart';
import 'copy.dart';
import 'tap_surface.dart';

class Segments extends StatelessWidget {
  const Segments({
    super.key,
    required this.labels,
    required this.index,
    required this.onChange,
  });

  final List<String> labels;
  final int index;
  final ValueChanged<int> onChange;

  @override
  Widget build(BuildContext context) {
    final position = labels.length == 1
        ? 0.0
        : -1 + 2 * index / (labels.length - 1);
    final duration = motionDuration(context, motionStandard);
    return Material(
      color: fieldColor,
      clipBehavior: Clip.antiAlias,
      borderRadius: BorderRadius.circular(30),
      child: Stack(
        children: [
          Positioned.fill(
            child: AnimatedAlign(
              duration: duration,
              curve: motionEase,
              alignment: AlignmentDirectional(position, 0),
              child: FractionallySizedBox(
                widthFactor: 1 / labels.length,
                heightFactor: 1,
                child: DecoratedBox(
                  decoration: BoxDecoration(
                    color: blue,
                    borderRadius: BorderRadius.circular(30),
                  ),
                ),
              ),
            ),
          ),
          Material(
            type: MaterialType.transparency,
            child: Row(
              children: [
                for (final (i, label) in labels.indexed)
                  Expanded(
                    child: Semantics(
                      selected: i == index,
                      button: true,
                      child: TapSurface(
                        borderRadius: BorderRadius.circular(30),
                        tint: i == index ? Colors.white : blue,
                        onTap: () {
                          if (i == index) return;
                          playSelectionFeedback();
                          onChange(i);
                        },
                        child: Padding(
                          padding: const EdgeInsets.symmetric(
                            vertical: 9,
                            horizontal: 3,
                          ),
                          child: Copy(
                            label,
                            size: 12,
                            color: i == index ? Colors.white : muted,
                            align: TextAlign.center,
                          ),
                        ),
                      ),
                    ),
                  ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
