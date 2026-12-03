import 'package:material_ui/material_ui.dart';

import '../widgets/brand.dart';
import 'responsive.dart';

class PageHeader extends StatelessWidget {
  const PageHeader({super.key, this.back = true, this.action});

  final bool back;
  final Widget? action;

  @override
  Widget build(BuildContext context) => SizedBox(
    height: usesDesktopLayout(context) ? 72 : 54,
    child: Row(
      children: [
        SizedBox(
          width: 42,
          child: back
              ? IconButton(
                  tooltip: 'Volver',
                  icon: const Icon(Icons.arrow_back, size: 19),
                  onPressed: () => Navigator.of(context).maybePop(),
                )
              : null,
        ),
        Expanded(
          child: Brand(
            compact: !usesDesktopLayout(context),
            alignment: usesDesktopLayout(context)
                ? MainAxisAlignment.start
                : MainAxisAlignment.center,
          ),
        ),
        SizedBox(width: 42, child: action),
      ],
    ),
  );
}
