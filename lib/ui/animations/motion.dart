import 'package:material_ui/material_ui.dart';

const motionQuick = Duration(milliseconds: 130);
const motionStandard = Duration(milliseconds: 240);
const motionEase = Curves.easeOutCubic;

bool reducesMotion(BuildContext context) =>
    MediaQuery.disableAnimationsOf(context) ||
    MediaQuery.reduceMotionOf(context);

Duration motionDuration(BuildContext context, Duration duration) =>
    reducesMotion(context) ? Duration.zero : duration;
