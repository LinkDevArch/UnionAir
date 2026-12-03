import 'package:material_ui/material_ui.dart';

import 'page_header.dart';
import 'responsive.dart';

class AppPage extends StatelessWidget {
  const AppPage({
    super.key,
    required this.children,
    this.footer,
    this.header = const PageHeader(),
    this.padding = const EdgeInsets.fromLTRB(24, 24, 24, 24),
  });

  final List<Widget> children;
  final Widget? header;
  final Widget? footer;
  final EdgeInsets padding;

  @override
  Widget build(BuildContext context) {
    final desktop = usesDesktopLayout(context);
    final pagePadding = desktop
        ? const EdgeInsets.fromLTRB(36, 30, 36, 28)
        : padding;
    final keyboardOpen = MediaQuery.viewInsetsOf(context).bottom > 0;
    final visibleHeader = keyboardOpen ? null : header;
    final content = Column(
      children: [
        if (visibleHeader != null)
          Padding(
            padding: EdgeInsets.fromLTRB(
              pagePadding.left,
              desktop ? pagePadding.top : 4,
              pagePadding.right,
              desktop ? 16 : 10,
            ),
            child: visibleHeader,
          ),
        Expanded(
          child: SingleChildScrollView(
            keyboardDismissBehavior: ScrollViewKeyboardDismissBehavior.onDrag,
            padding: pagePadding.copyWith(
              top: visibleHeader == null ? pagePadding.top : 0,
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                ...children,
                if (footer == null)
                  SizedBox(height: MediaQuery.paddingOf(context).bottom),
              ],
            ),
          ),
        ),
        if (footer case final widget?)
          SafeArea(
            top: false,
            minimum: desktop
                ? const EdgeInsets.fromLTRB(36, 12, 36, 24)
                : const EdgeInsets.fromLTRB(24, 8, 24, 16),
            child: desktop
                ? Align(
                    alignment: AlignmentDirectional.centerEnd,
                    child: ConstrainedBox(
                      constraints: const BoxConstraints(maxWidth: 340),
                      child: widget,
                    ),
                  )
                : widget,
          ),
      ],
    );
    return Scaffold(
      body: SafeArea(
        bottom: false,
        child: desktop
            ? Center(
                child: ConstrainedBox(
                  constraints: const BoxConstraints(maxWidth: 1240),
                  child: content,
                ),
              )
            : content,
      ),
    );
  }
}
