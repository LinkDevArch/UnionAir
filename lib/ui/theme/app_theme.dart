import 'package:material_ui/material_ui.dart';

import '../animations/page_transition.dart';
import 'colors.dart';
import 'typography.dart';

ThemeData unionAirTheme() => ThemeData(
  useMaterial3: true,
  colorScheme: ColorScheme.fromSeed(seedColor: blue)
      .copyWith(primary: blue, error: danger),
  scaffoldBackgroundColor: canvasColor,
  fontFamily: 'Poppins',
  textTheme: ThemeData.light().textTheme.apply(
    fontFamily: 'Poppins',
    fontFamilyFallback: symbolFontFallback,
    bodyColor: navy,
    displayColor: navy,
  ),
  splashFactory: NoSplash.splashFactory,
  highlightColor: blue.withValues(alpha: .18),
  hoverColor: blue.withValues(alpha: .07),
  focusColor: blue.withValues(alpha: .15),
  pageTransitionsTheme: PageTransitionsTheme(
    builders: {
      ...const PageTransitionsTheme().builders,
      TargetPlatform.android: const UnionAirPageTransition(),
      TargetPlatform.fuchsia: const UnionAirPageTransition(),
      TargetPlatform.linux: const UnionAirPageTransition(),
      TargetPlatform.macOS: const UnionAirPageTransition(),
      TargetPlatform.windows: const UnionAirPageTransition(),
    },
  ),
  dialogTheme: const DialogThemeData(
    backgroundColor: Colors.white,
    surfaceTintColor: Colors.transparent,
    shape: RoundedRectangleBorder(
      borderRadius: BorderRadius.all(Radius.circular(22)),
    ),
  ),
  datePickerTheme: const DatePickerThemeData(
    backgroundColor: Colors.white,
    surfaceTintColor: Colors.transparent,
    headerBackgroundColor: paleBlue,
    headerForegroundColor: navy,
    shape: RoundedRectangleBorder(
      borderRadius: BorderRadius.all(Radius.circular(22)),
    ),
  ),
  bottomSheetTheme: const BottomSheetThemeData(
    modalBackgroundColor: Colors.white,
    surfaceTintColor: Colors.transparent,
    dragHandleColor: Color(0xFFB5C6DB),
    shape: RoundedRectangleBorder(
      borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
    ),
  ),
  inputDecorationTheme: const InputDecorationTheme(
    isDense: true,
    filled: true,
    fillColor: fieldColor,
  ),
);
